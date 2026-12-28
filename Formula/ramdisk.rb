class Ramdisk < Formula
  desc "Manage tmpfs and APFS RAM disks on macOS"
  homepage "https://github.com/SaberWang8023/ramdisk-for-mac"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.1/ramdisk-v1.0.1-aarch64-apple-darwin.tar.gz"
      sha256 "f6efd47ab701cf0522f4dd0ec00b486a7f6ce9b82871b8f2adf687a456228e27"
    end
    on_intel do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.1/ramdisk-v1.0.1-x86_64-apple-darwin.tar.gz"
      sha256 "a36316a7188c37aabf46b650cb6d91d1faba7cb5a52100b538ed2e4748e58369"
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
    assert_equal "ramdisk 1.0.1", shell_output("#{bin}/ramdisk --version").strip
  end
end
