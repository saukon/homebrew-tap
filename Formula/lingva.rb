class Lingva < Formula
  desc "Standalone CLI for the Lingva localization platform"
  homepage "https://lingva.dev"
  version "0.1.10"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.10/assets/lingva-aarch64-apple-darwin.tar.gz"
      sha256 "2046c80234e3a9df717429aa1d3efe62c9cced636002ae65469e2889f4c6c584"
    else
      url "https://unpkg.com/@lingva/cli@0.1.10/assets/lingva-x86_64-apple-darwin.tar.gz"
      sha256 "0019917c87fc09b2b1a4a8349e94e3c0cb27d4cc6f964d5ef5bd83f81bdfc832"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.10/assets/lingva-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99542817cfb214526700150ef5c94de7df8eef3fbcc145975dba3456e256bae0"
    else
      url "https://unpkg.com/@lingva/cli@0.1.10/assets/lingva-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f83924671f9b11f31cdd4d2a834772426c5e00c857718c3f0de0fa07ad08069"
    end
  end

  def install
    bin.install "lingva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingva --version")
  end
end
