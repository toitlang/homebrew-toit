# frozen_string_literal: true

require "json"

tag, release_id, url, sha256 = ARGV
abort "usage: update-toit-release.rb TAG RELEASE_ID URL SHA256" unless sha256
abort "invalid release tag: #{tag}" unless tag.match?(/^v\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$/)
abort "invalid release ID: #{release_id}" unless release_id.match?(/^\d+$/)
abort "invalid SHA-256: #{sha256}" unless sha256.match?(/^\h{64}$/)

asset_name = "toit-#{tag}-with-submodules.tar.gz"
expected_url = "https://github.com/toitlang/toit/releases/download/#{tag}/#{asset_name}"
abort "unexpected release asset URL: #{url}" if url != expected_url

formula_path = ENV.fetch("FORMULA_PATH", "Formula/toit.rb")
state_path = ENV.fetch("STATE_PATH", ".github/toit-release.json")
formula = File.read(formula_path)

stable = <<~RUBY.gsub(/^/, "  ")
  url "#{url}"
  sha256 "#{sha256}"
RUBY

release_pattern = %r{^  url "https://github\.com/toitlang/toit/releases/download/[^"]+"\n  sha256 "\h{64}"\n}

if formula.match?(release_pattern)
  formula.sub!(release_pattern, stable)
elsif formula.match?(/^  license /)
  # `brew style` wants `url` and `sha256` between `homepage` and `license`.
  formula.sub!(/^  license /) { "#{stable}  license " }
else
  abort "could not find the Toit release or license declaration"
end

File.write(formula_path, formula)
File.write(state_path, "#{JSON.pretty_generate({ "release_id" => release_id.to_i, "tag" => tag })}\n")
