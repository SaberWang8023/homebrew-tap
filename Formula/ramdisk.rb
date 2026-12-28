class Ramdisk < Formula
  desc "Manage tmpfs and APFS RAM disks on macOS"
  homepage "https://github.com/SaberWang8023/ramdisk-for-mac"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.2/ramdisk-v1.0.2-aarch64-apple-darwin.tar.gz"
      sha256 "e5f110126f0c8c62a62daf6b9d3e98d4e59bc63a5296d47746fb6efb13570ad0"
    end
    on_intel do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.2/ramdisk-v1.0.2-x86_64-apple-darwin.tar.gz"
      sha256 "7117d15fac188a796d61572719a885aab2f6378ea67ef879ecc77fa055be4361"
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
    assert_equal "ramdisk 1.0.2", shell_output("#{bin}/ramdisk --version").strip
  end
end
