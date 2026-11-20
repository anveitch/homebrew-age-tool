class AgeTool < Formula
  desc "A full featured AGE encryption management tool for encrypting, decrypting and managing AGE key pairs with audit logging"
  homepage "https://github.com/anveitch/age-tool"
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anveitch/age-tool/releases/download/v1.2.1/age-tool-macos-arm64"
      sha256 "ff2a938566320793d5ec6c7c42d53198fc543cee208a448cd7e7798190232e67"
    end

    on_intel do
      url "https://github.com/anveitch/age-tool/releases/download/v1.2.1/age-tool-macos-intel"
      sha256 "6115ddd3f30e8675ee6b26e1552179c31cbd14113490dc96aaaa573f48169baa"
    end
  end

  def install
    # Determine the correct binary name based on architecture
    binary_name = if Hardware::CPU.arm?
      "age-tool-macos-arm64"
    else
      "age-tool-macos-intel"
    end

    # Make the binary executable and install it to the Homebrew bin directory
    chmod 0755, binary_name
    bin.install binary_name => "age-tool"
  end

  test do
    # Pipe q to quit immediately and verify the binary runs
    output = pipe_output("#{bin}/age-tool", "q\n", 0)
    assert_match "age-tool", output
  end
end
