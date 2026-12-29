class Cuisenv < Formula
  desc "Manage your app's Cuis environment"
  homepage "https://github.com/Cuis-Smalltalk/cuisenv"
  url "https://github.com/Cuis-Smalltalk/cuisenv/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "ef0d88e704fb07b8e80956fae4297d85a4f576092ffe6c75e196c1f8693e9505"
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
