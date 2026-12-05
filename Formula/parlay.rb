class Parlay < Formula
  desc "Enrich SBOMs with data from third party services"
  homepage "https://github.com/snyk/parlay/releases"
  url "https://github.com/snyk/parlay/releases/download/v0.11.1/parlay-0.11.1.tar.gz"
  sha256 "dd9a7ba54b31dc53e9f4c454a2e9369960c12ac45a48fd7df296221864131151"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    system "make", "test"
  end
end
