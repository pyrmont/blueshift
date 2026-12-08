class Blues < Formula
  desc "Archive Bluesky posts to GitHub"
  homepage "https://github.com/pyrmont/blueshift"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/pyrmont/blueshift/releases/download/v#{version}/blueshift-v#{version}-macos-aarch64.tar.gz"
      sha256 "bc9d89554b585c304f72779aa1ab545503ea4170af0bd9c8a6728c427b87193c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pyrmont/blueshift/releases/download/v#{version}/blueshift-v#{version}-linux-aarch64.tar.gz"
      sha256 "fba2c20c680bd8e797a33f837f8db20779333b5984138184f7fa19883c6aa261"
    end

    on_intel do
      url "https://github.com/pyrmont/blueshift/releases/download/v#{version}/blueshift-v#{version}-linux-x86_64.tar.gz"
      sha256 "c6882c6a0892753e58f7d1489aa0e8dac25b8afac059463e59ae7f7700a6a190"
    end
  end

  def install
    bin.install "blues"
    man1.install "blues.1"
    doc.install "README.md", "LICENSE"
  end

  test do
    assert_match "blues", shell_output("#{bin}/blues --help")
  end
end
