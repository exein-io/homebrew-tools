class Analyzer < Formula
  desc "CLI for Exein Analyzer - firmware and container security scanning"
  homepage "https://github.com/exein-io/homebrew-tools"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v2.0.0/analyzer-aarch64-apple-darwin.tar.gz"
      sha256 "75f4527d190e7dc03aed2c060b95f22342365ac2750e28f8a9bef8039cebb19f"
    end

    on_intel do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v2.0.0/analyzer-x86_64-apple-darwin.tar.gz"
      sha256 "82ea1a3d06ae69f3bfd8c3fedb29f1d01ba5597ae2de006955a380bb48635003"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v2.0.0/analyzer-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38f8a22ae48bd16cf700e3b5420771a236c325ba9ebaa6460b8307bd362529ed"
    end

    on_intel do
      url "https://github.com/exein-io/homebrew-tools/releases/download/analyzer-cli-v2.0.0/analyzer-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c80f16ba0cf1879cfa303cb9eb9067c3b9b366d8c0f6634e9cc50251db0f8b6"
    end
  end

  def install
    bin.install "analyzer"
  end

  test do
    assert_match "analyzer #{version}", shell_output("#{bin}/analyzer --version")
  end
end
