class AtlantisUi < Formula
  desc "Lua UIs in terminal panes, drawn with the Kitty graphics protocol"
  homepage "https://github.com/undefinedopcode/atlantis-ui"
  url "https://github.com/undefinedopcode/atlantis-ui/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "7c71c43206bb4aea124524f4ee3b4e6861e113d79cfd1e95c5c3cdae710509ef"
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

      To teach coding agents (Claude Code, Codex, ...) to build atlui apps:
        atlui skill install
    EOS
  end

  test do
    assert_match "atlui v#{version}", shell_output("#{bin}/atlui --version")
    system bin/"atlui", "new", "demo", "--kind", "app"
    system bin/"atlui", "--no-atlantis", "--png", "out.png", "demo.lua"
    assert_path_exists testpath/"out.png"
  end
end
