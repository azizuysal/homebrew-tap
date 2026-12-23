class Simtool < Formula
  desc "Browse iOS simulators and Android emulators, apps, and files"
  homepage "https://github.com/azizuysal/simtool"
  url "https://github.com/azizuysal/simtool/releases/download/v1.3.4/simtool_1.3.4_source.tar.gz"
  version "1.3.4"
  sha256 "5c7fdd7f8f76b8ab8acec91639e4cce37a70c9bd6247d302413949edfc9ed82a"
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
