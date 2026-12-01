class Dbvalet < Formula
  desc "Run an AI coding agent with a temporary PostgreSQL login it never sees."
  homepage "https://github.com/dbvalet/dbvalet"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.1.0/dbvalet-aarch64-apple-darwin.tar.xz"
      sha256 "5f21b86e5a84f5069998d6386d9d260221d621fc8d34466975ce5c5e1fc47337"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.1.0/dbvalet-x86_64-apple-darwin.tar.xz"
      sha256 "e9b638b697ab6657bf9a05891de1fd5888e309b602b8a512c5faab8cad76c009"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.1.0/dbvalet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2a4ecb8a217764a2f30dbfd35e3ef0d433173720e6174a1f3627239333fdec35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.1.0/dbvalet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "064e7130500f69243940aeb8294bd3f504ae8037b225d7819841b74b837b248f"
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
