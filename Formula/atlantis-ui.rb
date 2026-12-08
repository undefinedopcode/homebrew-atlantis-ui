class AtlantisUi < Formula
  desc "Lua UIs in terminal panes, drawn with the Kitty graphics protocol"
  homepage "https://github.com/undefinedopcode/atlantis-ui"
  url "https://github.com/undefinedopcode/atlantis-ui/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5dc6598d34ce981a0ca9c97031a431fde1c6a0997272cb9b29818ef198f03dfc"
  license "MIT"

  head "https://github.com/undefinedopcode/atlantis-ui.git", branch: "main"

  depends_on "go" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"
  end

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build",
           *std_go_args(
             output: bin/"atlui",
             ldflags: "-s -w -X main.version=v#{version}",
           ),
           "./cmd/atlui"
    pkgshare.install "examples"
    doc.install "README.md", "GUIDE.md"
  end

  def caveats
    <<~EOS
      atlui draws with the Kitty graphics protocol: run it in a terminal
      that has it, such as atlantis's. Examples are in
        #{opt_pkgshare}/examples
      and `atlui new NAME` starts a script of your own.
    EOS
  end

  test do
    assert_match "atlui v#{version}", shell_output("#{bin}/atlui --version")
    system bin/"atlui", "new", "demo", "--kind", "app"
    system bin/"atlui", "--no-atlantis", "--png", "out.png", "demo.lua"
    assert_path_exists testpath/"out.png"
  end
end
