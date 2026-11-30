class AgeTool < Formula
  desc "A full featured AGE encryption management tool for encrypting, decrypting and managing AGE key pairs with audit logging"
  homepage "https://github.com/anveitch/age-tool"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anveitch/age-tool/releases/download/v2.1.0/age-tool-macos-arm64"
      sha256 "22b2b10ba594437f62babc81626474caeb2949b4f1f358bbaadb3f917cad3773"
    end

    on_intel do
      url "https://github.com/anveitch/age-tool/releases/download/v2.1.0/age-tool-macos-intel"
      sha256 "933e533a5528dff55cfd81b11ddbcfc5a55fb03b05cdd16c0983af1ee93d7640"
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
