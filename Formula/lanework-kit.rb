class LaneworkKit < Formula
  desc "lwk: fast file, text, structural and session search for coding agents"
  homepage "https://github.com/lanework-dev/kit"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.5.0/lanework-kit-aarch64-apple-darwin.tar.xz"
      sha256 "9dc0ef18a8564a572d5a1c6a7142d76acf267725448c815ccfd5aa1b097098fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.5.0/lanework-kit-x86_64-apple-darwin.tar.xz"
      sha256 "74a839caeef4111cdcc87cad1e9914d127483ab9636b139d1c98fabe5d304638"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.5.0/lanework-kit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "53ce6a571e4671956a0be40b72e5003573ab993babe7e5f752cb2c8470dd729b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.5.0/lanework-kit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "ded75e170f42f90e4c7cb0ee4abf0f07f5be7182d5a7fe114f51ce9919d8d590"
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
