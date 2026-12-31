cask "tomado" do
  version "2.0.0"
  sha256 "4fee10e22d60f5705fb6207cfeffe64f986d741c52347bc72e20a81021d5ca3d"

  url "https://github.com/SeaPants/Tomado/releases/download/v#{version}/Tomado.zip"
  name "Tomado"
  desc "Minimalist Pomodoro timer with task management"
  homepage "https://github.com/SeaPants/Tomado"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Tomado.app"

  zap trash: "~/Library/Containers/com.example.Tomado"

  caveats <<~EOS
    Tomado is not notarized by Apple yet, so macOS blocks its first launch.
    Open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
