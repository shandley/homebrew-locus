# typed: false
# frozen_string_literal: true

class Locus < Formula
  desc "Genomic data packaging, integrity verification, and repository deposition"
  homepage "https://github.com/shandley/locus"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/shandley/locus/releases/download/v0.1.0/locus-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2726722af09d8ca1c6c888926c172250e0f6059be531ec7c891b1353896c88a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/shandley/locus/releases/download/v0.1.0/locus-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9bf5cf66a1eb38481c83d06dc1ebd923d44351fa2f8b4a62405cd0ed54f6bbf5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/shandley/locus/releases/download/v0.1.0/locus-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63bed9a2ee6e99d2e4a8a4a2e7c93f365da35717e082c4fed9c0ba89530c949e"
    end
  end

  def install
    bin.install "locus"
  end

  test do
    assert_match "locus", shell_output("#{bin}/locus --help")
  end
end
