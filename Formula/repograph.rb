class Repograph < Formula
  desc "Register, group, and expose local git repos as structured context for AI agents"
  homepage "https://github.com/maikbasel/repograph"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/maikbasel/repograph/releases/download/repograph-v0.6.1/repograph-aarch64-apple-darwin.tar.xz"
      sha256 "c5a773736b223c4d924d4c9d5014b16be0fdba85a6d4ba50b24cfcabffd1ea0b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/maikbasel/repograph/releases/download/repograph-v0.6.1/repograph-x86_64-apple-darwin.tar.xz"
      sha256 "cb04dbcf644cc33f079eae853e9da50214a7b2d04d21d166c09678ecff2962f8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/maikbasel/repograph/releases/download/repograph-v0.6.1/repograph-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "227781c505fddf0a2d6e739de3f42023ecaf55b02dd3eaa5b6396a743ad87ab5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/maikbasel/repograph/releases/download/repograph-v0.6.1/repograph-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f4343732aef7f0a1ff1a55c75c9d30dd2c97ada12122f7d8fc6be425a76c8f46"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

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
      bin.install "repograph"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "repograph"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "repograph"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "repograph"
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
