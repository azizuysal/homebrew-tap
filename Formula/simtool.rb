class Simtool < Formula
  desc "Browse iOS simulators and Android emulators, apps, and files"
  homepage "https://github.com/azizuysal/simtool"
  url "https://github.com/azizuysal/simtool/releases/download/v1.3.0/simtool_1.3.0_source.tar.gz"
  version "1.3.0"
  sha256 "85093575dc7fceb2af22bec541d3a9009d22c949b730dcb72956a586b057b661"
  license "MIT"

  depends_on "go" => :build
  depends_on macos: :ventura

  def install
    ENV["CGO_ENABLED"] = "1"
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "13.0"
    ldflags = "-s -w -X main.version=v#{version} -X main.builtBy=homebrew"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/simtool"
  end

  test do
    assert_match "simtool version v#{version}", shell_output("#{bin}/simtool --version")
  end
end
