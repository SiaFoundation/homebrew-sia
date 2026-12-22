class Renterd < Formula
  desc "Renting application for the Sia network"
  homepage "https://github.com/SiaFoundation/renterd"
  url "https://github.com/SiaFoundation/renterd.git",
      tag:      "v2.9.7",
      revision: "8861b6dd298b6778267c50f174b6c0c73beaa0da"

  depends_on "gcc" => :build
  depends_on "go" => :build

  def install
    system "go", "generate", "./..."
    system "go", "build", "-tags='netgo'", "-trimpath", "-o", bin/"renterd",
           "-a", "-ldflags", "-s -w", "./cmd/renterd"
  end

  test do
    system "#{bin}/renterd", "version"
  end
end
