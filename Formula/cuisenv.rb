class Cuisenv < Formula
  desc "Manage your app's Cuis environment"
  homepage "https://github.com/Cuis-Smalltalk/cuisenv"
  url "https://github.com/Cuis-Smalltalk/cuisenv/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "6f7227652650c39a5742a4239107af34a244cd6be08af68187001aad57441cf2"
  license "MIT"

  def install
    bin.install Dir["bin/*"]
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
  end
end
