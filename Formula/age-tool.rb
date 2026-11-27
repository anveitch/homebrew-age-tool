class AgeTool < Formula
  desc "A full featured AGE encryption management tool for encrypting, decrypting and managing AGE key pairs with audit logging"
  homepage "https://github.com/anveitch/age-tool"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/anveitch/age-tool/releases/download/v2.0.0/age-tool-macos-arm64"
      sha256 "ab5904b6e05406f13678999954486d35accde1888e9d0d44254eae21245a8ec2"
    end

    on_intel do
      url "https://github.com/anveitch/age-tool/releases/download/v2.0.0/age-tool-macos-intel"
      sha256 "00946343127abe78c5a2b9cc3ca95f6ed484a9370afb9168188047d8f597b6a4"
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
