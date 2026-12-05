class LaneworkKit < Formula
  desc "lwk: fast file, text, structural and session search for coding agents"
  homepage "https://github.com/lanework-dev/kit"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.1/lanework-kit-aarch64-apple-darwin.tar.xz"
      sha256 "50e9ff8b83ba7adf7738ec100907406914242625b3c0daddf8e62acf25cebb88"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.1/lanework-kit-x86_64-apple-darwin.tar.xz"
      sha256 "e6c5d96916cd31ded24b975c356d3a2a062d42683d59046731f872114558cc64"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.1/lanework-kit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f910a9b9df5503e6016d0edfd5c1a4345c13863efba0f671a6fa668cf8e19eea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.1/lanework-kit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "c0c03f208c755f29e44e8ebfb0b2c03a9660b41d6b88d8360cdba81283237720"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lwk"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lwk"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lwk"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lwk"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
