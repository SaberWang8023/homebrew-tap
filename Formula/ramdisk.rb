class Ramdisk < Formula
  desc "管理 macOS 的 tmpfs 和 APFS 内存盘"
  homepage "https://github.com/SaberWang8023/ramdisk-for-mac"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.0/ramdisk-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "88ed11f710504e176f342378963b14e3396d812a3f84fe47f8080c4d21918b23"
    end
    on_intel do
      url "https://github.com/SaberWang8023/ramdisk-for-mac/releases/download/v1.0.0/ramdisk-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "11155de2b0cff905520a425f71b3470bae8691f30f797f5973d4ce1fed3efb97"
    end
  end

  depends_on macos: :monterey

  def install
    bin.install "ramdisk"
  end

  def caveats
    <<~EOS
      安装或升级后请执行 ramdisk setup。
      卸载前请先保存盘内数据，执行 ramdisk stop 和 ramdisk uninstall。
    EOS
  end

  test do
    assert_equal "ramdisk 1.0.0", shell_output("#{bin}/ramdisk --version").strip
  end
end
