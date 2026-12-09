class Lingva < Formula
  desc "Standalone CLI for the Lingva localization platform"
  homepage "https://lingva.dev"
  version "0.1.9"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.9/assets/lingva-aarch64-apple-darwin.tar.gz"
      sha256 "ef24bb5da3cbd2b2df70b517115041c35669724b2605cfa8a4821229881e6980"
    else
      url "https://unpkg.com/@lingva/cli@0.1.9/assets/lingva-x86_64-apple-darwin.tar.gz"
      sha256 "8469602e6eb136549076018fb977a8759517809b1c22f9985b6a77c123473a9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://unpkg.com/@lingva/cli@0.1.9/assets/lingva-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1811e396943aaf87f4914dfb41c012510e027ef32865acafa0db4f51e6c85bc2"
    else
      url "https://unpkg.com/@lingva/cli@0.1.9/assets/lingva-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ea465c723d3effc32eaebddf758bc97119d58ec6e447f6f805c4f89b9214dfa"
    end
  end

  def install
    bin.install "lingva"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingva --version")
  end
end
