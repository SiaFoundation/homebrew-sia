class Hostd < Formula
  desc "Hosting daemon for the Sia network"
  homepage "https://github.com/SiaFoundation/hostd"
  url "https://github.com/SiaFoundation/hostd.git",
      tag:      "v2.13.0",
      revision: "408ce77f3da4c737db85a88e7629039a8a94383a"

  depends_on "gcc" => :build
  depends_on "go" => :build

  def install
    system "go", "generate", "./..."
    system "go", "build", "-tags='netgo'", "-trimpath", "-o", bin/"hostd",
           "-a", "-ldflags", "-s -w", "./cmd/hostd"
  end

  test do
    system "#{bin}/hostd", "version"
  end
end
