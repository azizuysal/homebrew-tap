class Simtool < Formula
  desc "Browse iOS simulators and Android emulators, apps, and files"
  homepage "https://github.com/azizuysal/simtool"
  url "https://github.com/azizuysal/simtool/releases/download/v1.3.3/simtool_1.3.3_source.tar.gz"
  version "1.3.3"
  sha256 "1ef7f24eb5db45778df2ea6b63829f6ff90b0db9f2c8c59f408d8143ff25a4af"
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
