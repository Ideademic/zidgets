class Zidgets < Formula
  desc "Minimal OhMyZsh alternative — one source line in your zshrc and that's it"
  homepage "https://github.com/Ideademic/Zidgets"
  url "https://github.com/Ideademic/Zidgets/archive/refs/tags/v0.1.0.tar.gz"
  # Replace with the real sha256 after cutting the v0.1.0 release:
  #   curl -L https://github.com/Ideademic/Zidgets/archive/refs/tags/v0.1.0.tar.gz | shasum -a 256
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "Apache-2.0"
  head "https://github.com/Ideademic/Zidgets.git", branch: "main"

  def install
    # Install the CLI under libexec, the runtime template under pkgshare, and
    # create a thin shell wrapper in bin/ that tells the CLI where to find
    # the template (so `zidgets init` works regardless of where brew puts us).
    libexec.install "bin/zidgets"
    pkgshare.install "lib/zidgetsrc"

    (bin/"zidgets").write <<~SH
      #!/bin/sh
      exec env ZIDGETS_RC_TEMPLATE="#{pkgshare}/zidgetsrc" "#{libexec}/zidgets" "$@"
    SH
    (bin/"zidgets").chmod 0755

    doc.install "README.md" if File.exist? "README.md"
  end

  def caveats
    <<~EOS
      To finish setup, run:
        zidgets init

      That writes ~/.zidgetsrc and appends `source ~/.zidgetsrc` to your ~/.zshrc.
      Then start a new shell (or run `source ~/.zidgetsrc`) and try:
        zidgets install <user/repo>

      Docs: https://github.com/Ideademic/Zidgets/tree/main/docs
    EOS
  end

  test do
    assert_match "zidgets", shell_output("#{bin}/zidgets --version")
    assert_match "minimal OhMyZsh alternative", shell_output("#{bin}/zidgets help")

    # Verify the template is reachable from the wrapper and that `init`
    # produces a valid zidgetsrc in an isolated HOME.
    ENV["HOME"] = testpath
    system "#{bin}/zidgets", "init", "--zshrc=#{testpath}/.zshrc"
    assert_predicate testpath/".zidgetsrc", :exist?
    assert_match "source ~/.zidgetsrc", (testpath/".zshrc").read
  end
end
