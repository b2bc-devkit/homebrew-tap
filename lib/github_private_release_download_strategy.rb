# frozen_string_literal: true

# Download strategy for release assets in private GitHub repositories.
#
# GitHub's browser-facing release asset URLs do not expose private assets to
# Homebrew's normal unauthenticated `curl` download. Resolve the release asset
# through the GitHub API instead, then download the API asset URL with
# `Accept: application/octet-stream`. The token is passed through Homebrew's
# `secrets:` mechanism so it is redacted from command output.
class GitHubPrivateReleaseDownloadStrategy < AbstractFileDownloadStrategy
  def initialize(url, name, version, **meta)
    super

    match_data = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+)\z}.match(url)
    raise ArgumentError, "not a GitHub release asset URL: #{url}" unless match_data

    @owner, @repo, @tag, @asset_name = match_data.captures
  end

  def fetch(timeout: nil)
    ohai "Downloading #{url}"
    if cached_location.exist?
      puts "Already downloaded: #{cached_location}"
    else
      token = github_token
      asset_url = resolve_asset_url
      begin
        Utils::Curl.curl_download(
          asset_url,
          to: temporary_path,
          header: [
            "Accept: application/octet-stream",
            "Authorization: token #{token}",
            "X-GitHub-Api-Version: 2022-11-28",
          ],
          secrets: [token],
          timeout:
        )
      rescue ErrorDuringExecution => e
        details = e.stderr.to_s.split("\n").reject(&:empty?).last
        raise CurlDownloadStrategyError.new(url, details)
      end
      cached_location.dirname.mkpath
      temporary_path.rename(cached_location.to_s)
    end

    create_symlink_to_cached_download(cached_location)
  end

  def clear_cache
    super
    rm_rf(temporary_path)
  end

  private

  attr_reader :owner, :repo, :tag, :asset_name

  def resolved_basename
    asset_name
  end

  def github_token
    token = GitHub::API.credentials
    return token unless token.nil? || token.empty?

    raise CurlDownloadStrategyError.new(
      url,
      "GitHub authentication is required for this private release asset. " \
      "Run `gh auth login` or set HOMEBREW_GITHUB_API_TOKEN.",
    )
  end

  def resolve_asset_url
    release = GitHub.get_release(owner, repo, tag)
    asset = release.fetch("assets", []).find { |entry| entry["name"] == asset_name }
    return asset.fetch("url") if asset

    raise CurlDownloadStrategyError.new(
      url,
      "release asset #{asset_name} was not found in #{owner}/#{repo} #{tag}",
    )
  rescue GitHub::API::Error, KeyError => e
    raise CurlDownloadStrategyError.new(url, e.message)
  end
end
