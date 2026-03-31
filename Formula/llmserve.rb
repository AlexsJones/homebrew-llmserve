class Llmserve < Formula
  desc "TUI for serving local LLM models — pick a model, pick a backend, serve it"
  homepage "https://github.com/AlexsJones/llmserve"
  version "0.0.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "df5c7e3fb9c2c07054115d9df4048bad2b2086b6229a2b59f4c82f1a543c9650"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0c0f7f06e1f58553b6f17253c96011777e96e43bd5b9180d3c267bfd466a4ca4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a2d2b331085f37d3d44f4ff1923255f20cdec631fd7cc5358be239668227fe47"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "36888781ddff2245680d17291e9a991d6ba4d0884e3ab4e2056ac4d771e09096"
    end
  end

  def install
    bin.install "llmserve"
  end

  test do
    assert_match "llmserve", shell_output("#{bin}/llmserve --help")
  end
end
