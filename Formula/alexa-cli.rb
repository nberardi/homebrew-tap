class AlexaCli < Formula
  desc "Control Amazon Alexa from your terminal"
  homepage "https://github.com/nberardi/alexa-cli"
  license "MIT"

  # URL and SHA256 are set by alexa-cli release workflow.
  url "https://github.com/nberardi/alexa-cli/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    assert_match "alexa-cli", shell_output("#{bin}/alexa-cli --help")
  end
end
