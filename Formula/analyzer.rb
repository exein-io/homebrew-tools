class Analyzer < Formula
  desc "CLI for Exein Analyzer - firmware and container security scanning"
  homepage "https://github.com/exein-io/homebrew-tools"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v1.2.0/analyzer-aarch64-apple-darwin.tar.gz"
      sha256 "d918b822166ad22977ca0ba4304bf6b3ed1722c64199c0ea0c92f068295359b4"
    end

    on_intel do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v1.2.0/analyzer-x86_64-apple-darwin.tar.gz"
      sha256 "87b049ea829d45672fc8648f8a48615aabf0e10a4f3babcfb225fa143b78ef60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v1.2.0/analyzer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1220a315607435452905d9d6c169a8876b4bb623405e043126a3d94cefe0acf6"
    end

    on_intel do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v1.2.0/analyzer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f36d79cc6273534b91274a4e14a132620976b379cc9c0c9f5f8098ec626aab21"
    end
  end

  def install
    bin.install "analyzer"
  end

  test do
    assert_match "analyzer #{version}", shell_output("#{bin}/analyzer --version")
  end
end
