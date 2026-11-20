class AgeTool < Formula
  desc "A full featured AGE encryption management tool for encrypting, decrypting and managing AGE key pairs with audit logging"
  homepage "https://github.com/anveitch/age-tool"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anveitch/age-tool/releases/download/v1.2.2/age-tool-macos-arm64"
      sha256 "b30e74918afffab671f3eda9391dfb636e52029cf381189bdd2cad2978be73e1"
    end

    on_intel do
      url "https://github.com/anveitch/age-tool/releases/download/v1.2.2/age-tool-macos-intel"
      sha256 "b8243b00c89fa2bd36890e12856fc1d2dafe5ba8a019c4c3b3298d8820709254"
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
