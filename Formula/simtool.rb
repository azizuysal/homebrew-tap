class Simtool < Formula
  desc "Browse iOS simulators and Android emulators, apps, and files"
  homepage "https://github.com/azizuysal/simtool"
  url "https://github.com/azizuysal/simtool/releases/download/v1.3.1/simtool_1.3.1_source.tar.gz"
  version "1.3.1"
  sha256 "0ea30f3f4683bfbb95db7148feae0006f759938f93668a98d0ba16de17051283"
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
