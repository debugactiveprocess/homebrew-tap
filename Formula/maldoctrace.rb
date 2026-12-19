class Maldoctrace < Formula
  desc "Analyzer for malicious documents and scripts that emulates their code safely"
  homepage "https://github.com/debugactiveprocess/MaldocTrace"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/debugactiveprocess/MaldocTrace/releases/download/v1.1.0/maldocTrace_1.1.0_darwin_arm64.tar.gz"
      sha256 "597502deb7fb3f8491dd2c464390a1d74d7689cb0e8546975f88d91eb25cc5ba"
    end
    on_intel do
      url "https://github.com/debugactiveprocess/MaldocTrace/releases/download/v1.1.0/maldocTrace_1.1.0_darwin_amd64.tar.gz"
      sha256 "bc18f4ca85e315bd01e64e906a733b39ca9861e118fb67d9ea941c90e50ab9ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/debugactiveprocess/MaldocTrace/releases/download/v1.1.0/maldocTrace_1.1.0_linux_arm64.tar.gz"
      sha256 "1cba97d10c7990e4e503d79b16770d7d0652528e0e8e59bac0ab9b0253b517e3"
    end
    on_intel do
      url "https://github.com/debugactiveprocess/MaldocTrace/releases/download/v1.1.0/maldocTrace_1.1.0_linux_amd64.tar.gz"
      sha256 "94169ff2592dc83489d098fdeef8a2a90adc26da410679263cd36670e604718a"
    end
  end

  def install
    bin.install "maldocTrace"
    bin.install_symlink "maldocTrace" => "maldoctrace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maldoctrace version")
  end
end
