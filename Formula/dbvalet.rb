class Dbvalet < Formula
  desc "Run an AI coding agent with a temporary PostgreSQL login it never sees."
  homepage "https://github.com/dbvalet/dbvalet"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.3.0/dbvalet-aarch64-apple-darwin.tar.xz"
      sha256 "fbfbc9304451ab10696116a88f83600af5d318825827c89ecf3b430fe62f4816"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.3.0/dbvalet-x86_64-apple-darwin.tar.xz"
      sha256 "879f9813765228ca0854604b37815890d247014f54a1a1d4f6c85c0073728991"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.3.0/dbvalet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6d8095b2d29f77f057bc9a850367317d195d909aa1994472e10fe867f8882206"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.3.0/dbvalet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b01dea98ea0e074a7315bea9c864f6eb83d6d39644c876065508fb840116c410"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "dbvalet"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dbvalet"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dbvalet"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dbvalet"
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
