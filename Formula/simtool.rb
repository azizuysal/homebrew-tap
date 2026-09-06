class Simtool < Formula
  desc "Terminal UI for iOS Simulator management"
  homepage "https://github.com/azizuysal/simtool"
  url "https://github.com/azizuysal/simtool/releases/download/v1.2.1/simtool_1.2.1_source.tar.gz"
  version "1.2.1"
  sha256 "e11198c2d6b0c0adb91876d47ba34c3bfcb1c878852bb46f4423a14a5eaa3e08"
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
