class AppStoreListing < Formula
  desc "Keep an iOS or macOS App Store listing in Git and sync it with App Store Connect"
  homepage "https://github.com/jnersn/app-store-listing"
  url "https://github.com/jnersn/app-store-listing/archive/refs/tags/0.1.0.tar.gz"
  sha256 "728b2c3e2465bb20d10c708f9e673e8b675d47045225993809f4cbd9764027d4"
  license "MIT"
  head "https://github.com/jnersn/app-store-listing.git", branch: "main"

  depends_on :macos

  def install
    libexec.install "app_store_listing.py"
    bin.install_symlink libexec/"app_store_listing.py" => "app-store-listing"
  end

  test do
    (testpath/"en-US").mkpath
    (testpath/"en-US/name.txt").write "My App\n"
    (testpath/"en-US/description.txt").write "Does things.\n"
    (testpath/"en-US/keywords.txt").write "tool,utility\n"
    (testpath/"en-US/support_url.txt").write "https://example.com/support\n"
    (testpath/"app-store.conf").write "BUNDLE_ID=com.example.app\nPLATFORM=IOS\n"
    assert_match "1 locales pass", shell_output("#{bin}/app-store-listing --root #{testpath} check")
  end
end
