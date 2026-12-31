class Cuisenv < Formula
  desc "Manage your app's Cuis environment"
  homepage "https://github.com/Cuis-Smalltalk/cuisenv"
  url "https://github.com/Cuis-Smalltalk/cuisenv/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "3adb85e9153cf4055635bebe0378870f0a2f00a9a96a0754ca87542c34d82e2a"
  license "MIT"

  def install
    bin.install "bin/cuis", "bin/cuisenv"
  end

  test do
    cuis = testpath/".cuis/base"
    system "git", "init", cuis
    system "git", "-C", cuis, "config", "cuis.version", "1.0"
    vm = cuis/(OS.mac? ? "CuisVM.app/Contents/MacOS/Squeak" : "RunCuisOnLinux.sh")
    vm.write "#!/bin/bash\necho $@"
    vm.chmod 0755
    (cuis/"CuisImage/Cuis1.0-0001.image").write ""
    (testpath/".cuis-version").write "1.0"

    assert_match "#{cuis}/CuisImage/Cuis1.0-0001.image", shell_output(bin/"cuis")
    assert_equal "cuisenv #{version}\n", shell_output("#{bin}/cuisenv --version")
  end
end
