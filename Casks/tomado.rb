cask "tomado" do
  version "2.4.0"
  sha256 "607a2e7579e9cf8515fef0975a7649c859892b352197a75b3522fcf8d759a7cf"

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
  binary "#{appdir}/Tomado.app/Contents/Helpers/tomado"

  zap trash: [
    "~/Library/Containers/app.koike.tomado",
    "~/Library/Containers/com.example.Tomado",
  ]

  caveats <<~EOS
    Tomado is not notarized by Apple yet, so macOS blocks its first launch.
    Open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
    If you use the tomado command, allow it the same way.
  EOS
end
