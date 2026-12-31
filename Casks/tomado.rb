cask "tomado" do
  version "2.1.0"
  sha256 "07675c94b1aa5caba198594b99f44f17bfcc9875b25b41ea004117f7944da684"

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

  zap trash: [
    "~/Library/Containers/app.koike.tomado",
    "~/Library/Containers/com.example.Tomado",
  ]

  caveats <<~EOS
    Tomado is not notarized by Apple yet, so macOS blocks its first launch.
    Open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
