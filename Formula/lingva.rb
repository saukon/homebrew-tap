class Lingva < Formula
  desc "Standalone CLI for the Lingva localization platform"
  homepage "https://lingva.dev"
  version "0.1.6"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.6/assets/lingva-aarch64-apple-darwin.tar.gz"
      sha256 "bdddb60fb8fa7ca7e966bc7ed008003335e7895537154afc53bc6963da9cbf5f"
    else
      url "https://unpkg.com/@lingva/cli@0.1.6/assets/lingva-x86_64-apple-darwin.tar.gz"
      sha256 "3ae8c424c800893a3b75e54abfcf745b193ac8259dca623d7c03b623422b8b92"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.6/assets/lingva-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d507a4bb2484988250843812269461cc8cda53bf8bc798d10a0db7daf7d07b09"
    else
      url "https://unpkg.com/@lingva/cli@0.1.6/assets/lingva-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8ce8728f422665dd5aca79379ebcf0a8ed31a15184cdf6453fc8c98165a0bfbc"
    end
  end

  def install
    bin.install "lingva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingva --version")
  end
end
