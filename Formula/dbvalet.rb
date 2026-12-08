class Dbvalet < Formula
  desc "Run an AI coding agent with a temporary PostgreSQL login it never sees."
  homepage "https://github.com/dbvalet/dbvalet"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.2.0/dbvalet-aarch64-apple-darwin.tar.xz"
      sha256 "af3a74feea99bec6743bde0844e4dedc607e5a23445bf0a82066105b569b539e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.2.0/dbvalet-x86_64-apple-darwin.tar.xz"
      sha256 "2551b8af062e24b5d97e8bda965255a5af3dd743aadebff8a88666119d9b3658"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.2.0/dbvalet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "96a28ee371ea349ced768b83dc8d3e12c02462e431d3994ee1294e46755fcab0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dbvalet/dbvalet/releases/download/v0.2.0/dbvalet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6593fe3fd57806e3593cad9fdaf5ae7186b29bdd367e64b77db7eec88dc56480"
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
