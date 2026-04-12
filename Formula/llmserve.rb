class Llmserve < Formula
  desc "TUI for serving local LLM models — pick a model, pick a backend, serve it"
  homepage "https://github.com/AlexsJones/llmserve"
  version "0.0.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "161463fd3c6762e4065d3cfcef9b67d0e172daeffb75acb10b4a23cc87730988"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e178f29543d5dbbe20f5c5c7eec500f640394b0dee0a7f082d9c62354e4f6524"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d95ab8ab96e4ecd78c06218f344ec0465a4c5e7a9563e418ef108acf433e7d24"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d0d3fe0b6282379360f6813264dcea6d88f9467123806b6a1d335561c1519063"
    end
  end

  def install
    bin.install "llmserve"
  end

  test do
    assert_match "llmserve", shell_output("#{bin}/llmserve --help")
  end
end
