class Llmserve < Formula
  desc "TUI for serving local LLM models — pick a model, pick a backend, serve it"
  homepage "https://github.com/AlexsJones/llmserve"
  version "0.0.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "94f552ee4c484f1fef8563e3bacc2422b02258c89b9bf490ff0eae8f8b7fdbb1"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "68d54d52902a31636e1ad4eebe23633562fa79416bb75ec6bb52d7240ec532c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5c487ec5780bfc86b93a6991cd2f53422496e6940c05d2b08305ac62d29334f"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4d7d36f86e1ac10ba5fee9c6e0d3284ef6d0e1f32cba26e94c03824b5b23677b"
    end
  end

  def install
    bin.install "llmserve"
  end

  test do
    assert_match "llmserve", shell_output("#{bin}/llmserve --help")
  end
end
