class Llmserve < Formula
  desc "TUI for serving local LLM models — pick a model, pick a backend, serve it"
  homepage "https://github.com/AlexsJones/llmserve"
  version "0.0.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "dffe9e0abc186337b640962b95ae9345badf3e803f45909cf1ae1413ea9ed20b"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "105a609dc287a20b8e436b9d0ef3e959689d010f7e55b8a6cc4708c4dc0bb270"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bfb28a85687e84a3c6e8bb08ff059ccc470f78e668b2b4c6e0529e2284f37fa9"
    else
      url "https://github.com/AlexsJones/llmserve/releases/download/v#{version}/llmserve-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c51937b74a21b67375950c700be60f719de2a517538c8af640d8baf4a9ddc98"
    end
  end

  def install
    bin.install "llmserve"
  end

  test do
    assert_match "llmserve", shell_output("#{bin}/llmserve --help")
  end
end
