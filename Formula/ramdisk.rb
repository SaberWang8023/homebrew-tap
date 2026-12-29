class Ramdisk < Formula
  desc "Manage tmpfs and APFS RAM disks on macOS"
  homepage "https://github.com/SaberWang8023/ramdisk-for-mac"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.3/ramdisk-v1.0.3-aarch64-apple-darwin.tar.gz"
      sha256 "609bca21c1f87563fd476d2fb858950ef51c0f5df901beafa042802bedfc1037"
    end
    on_intel do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.3/ramdisk-v1.0.3-x86_64-apple-darwin.tar.gz"
      sha256 "99f672804a62ea3fdec225f625ab3239f03292bf97474c26c01e52e893bf62a0"
    end
  end

  depends_on macos: :monterey

  def install
    bin.install "ramdisk"
  end

  def caveats
    <<~EOS
      Run 'ramdisk setup' after installing or upgrading ramdisk.
      Before uninstalling, back up your RAM disk data.
      Then run 'ramdisk stop' followed by 'ramdisk uninstall'.
    EOS
  end

  test do
    assert_equal "ramdisk 1.0.3", shell_output("#{bin}/ramdisk --version").strip
  end
end
