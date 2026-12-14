cask "beanview-app" do
  version "0.1.0"
  sha256 "7d3f1044a672ed972b11c0bc03f973a6a5370159e78c450b2345cf4718da8ff1"

  url "https://github.com/leizha/beanview/archive/refs/tags/v#{version}.tar.gz"
  name "Beanview"
  desc "Applications shortcut for the locally built Beanview media browser"
  homepage "https://github.com/leizha/beanview"

  depends_on formula: "leizha/tap/beanview"
  depends_on macos: :sonoma

  postflight_steps do
    symlink "libexec/Beanview.app", "Beanview.app",
            source_base: :formula_opt_prefix, source_formula: "beanview",
            target_base: :appdir, remove_on_uninstall: true
  end
end
