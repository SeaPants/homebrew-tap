cask "tomado" do
  version "2.2.0"
  sha256 "68e6700d2986e5aee1f95d0402508711d5b1c93f38ac4fe0047bd6f2a95bb77e"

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
