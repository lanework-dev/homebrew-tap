class LaneworkKit < Formula
  desc "lwk: fast file, text, structural and session search for coding agents"
  homepage "https://github.com/lanework-dev/kit"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.0/lanework-kit-aarch64-apple-darwin.tar.xz"
      sha256 "358707c7a63944a18319a77b4da9aa6f187ffefef508a99cfbb14da8f836db5a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.0/lanework-kit-x86_64-apple-darwin.tar.xz"
      sha256 "9419925fbb6e2ac27edeb4ad43da7a0fb02b73ea5b8b6546837e523660c7bff3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.0/lanework-kit-aarch64-unknown-linux-musl.tar.xz"
      sha256 "4d1d6ac396e483a00b3f51c652b8c269a05ffdc05cd985e630acdac422cd3013"
    end
    if Hardware::CPU.intel?
      url "https://github.com/lanework-dev/kit/releases/download/v0.4.0/lanework-kit-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e9b91a90d63aa2544add215d3bf75b01378cb6344a8cb497f62d0bbc17267f6b"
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
