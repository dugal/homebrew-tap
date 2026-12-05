# frozen_string_literal: true

class VeraUnison < Formula
  desc "VeraCrypt container create, mount, sync, and unmount scripts"
  homepage "https://github.com/dugal/homebrew-tap"
  url "https://github.com/dugal/vera_unison/releases/download/v3.0.1/vera-unison-v3.0.1.tar.gz"
  sha256 "75a24a249b339fbaa8229d435b505814ea9661033a02522da46bf936faa9e669"
  license "MIT"

  depends_on "unison"
  # veracrypt is a cask: brew install --cask veracrypt

  def install
    # The `vera` dispatcher is the only command on PATH (the
    # vera-* compatibility shims were removed in v3.0.0); the inlined
    # implementation scripts live in libexec/ and are exec'd by the
    # dispatcher (bin/../libexec resolution).
    bin.install "vera"
    libexec.install Dir["libexec/*"]
    doc.install "CHANGELOG.md"
  end

  # vera sync seeds its unison profile only when that profile is
  # missing or empty, then preserves it byte-for-byte. So an upgrade that
  # changes the baseline cannot deliver the change to an install that already
  # has a profile -- the operator has to be told. This is the release note
  # that reaches them at the moment they upgrade.
  def caveats
    <<~EOS
      vera sync seeds its unison profile (vera-sync.prf) once and then never
      modifies it, so a new release's baseline ignore patterns and preferences
      do NOT reach a profile you already have.

      To see what this version's baseline adds, and the exact lines to paste:

        vera diag profile

      It is read-only -- it never edits a profile.
    EOS
  end

  test do
    system "#{bin}/vera", "--version"
    system "#{bin}/vera", "create", "--version"
    system "#{bin}/vera", "selftest", "--version"
  end
end
