# frozen_string_literal: true

require "json"
require "rubygems/version"

# Input: the JSON returned by the official GitHub releases/latest endpoint.
release = JSON.parse($stdin.read)
unless release.fetch("draft") == false && release.fetch("prerelease") == false
  abort "Expected a published, non-prerelease release"
end
tag = release.fetch("tag_name")
version = tag[/\Av([0-9]+\.[0-9]+\.[0-9]+)\z/, 1]
abort "Expected a stable tag in vX.Y.Z format" unless version

path = File.expand_path("../Formula/cliproxyapi.rb", __dir__)
formula = File.read(path)
section = /(?<=^  # BEGIN upstream release\n).*?(?=^  # END upstream release$)/m
current = formula[section]
abort "Missing release block in the formula" unless current
packaged = current[/^  version "([0-9]+\.[0-9]+\.[0-9]+)"$/, 1]
abort "Missing version in the formula" unless packaged
if Gem::Version.new(version) < Gem::Version.new(packaged)
  abort "Refusing to downgrade the formula from #{packaged} to #{version}"
end

lines = ["  version \"#{version}\""]
assets = release.fetch("assets")
{ "arm" => "aarch64", "intel" => "amd64" }.each do |cpu, arch|
  name = "CLIProxyAPI_#{version}_darwin_#{arch}.tar.gz"
  asset = assets.find { |entry| entry.fetch("name") == name }
  unless asset && asset["state"] == "uploaded" && asset.fetch("size").positive? && asset["digest"]
    puts "Waiting for #{name} and its digest; keeping #{packaged}. The next run will retry."
    exit 0
  end

  url = "https://github.com/router-for-me/CLIProxyAPI/releases/download/#{tag}/#{name}"
  abort "Unexpected download URL for #{name}" unless asset.fetch("browser_download_url") == url
  sha256 = asset.fetch("digest")[/\Asha256:([0-9a-f]{64})\z/, 1]
  abort "Invalid SHA-256 for #{name}" unless sha256

  lines.concat([
    "",
    "  on_#{cpu} do",
    "    url \"#{url}\"",
    "    sha256 \"#{sha256}\"",
    "  end",
  ])
end

metadata = lines.join("\n") + "\n"
if version == packaged
  abort "Metadata changed for the already-published #{tag}; inspect manually" unless metadata == current
  puts "Already up to date: #{tag}."
else
  File.write(path, formula.sub(section) { metadata })
  puts "Updated the formula from v#{packaged} to #{tag} (Apple Silicon and Intel)."
end
