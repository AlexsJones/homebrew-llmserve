class Llmserve < Formula
  desc "TUI for serving local LLM models — pick a model, pick a backend, serve it"
  homepage "https://github.com/AlexsJones/llmserve"
  version "0.0.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3d452892d28913e5bb5aa7d99d55cd362520236f30a0ad20e66eb2cc0d2db9ff"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "157484a2d0bf071f830ff2e6d26f276a92687baba50223593058d3c107ad7480"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec4ea2d8857c00404724b0f8723af522989844206261b7343b4c938488184106"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d726b1f872902bca270680ff0d71237016360ff9fe255241527ad60a55ca261"
    end
  end

  def install
    bin.install "llmserve"
  end

  test do
    assert_match "llmserve", shell_output("#{bin}/llmserve --help")
  end
end
