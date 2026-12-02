# typed: false
# frozen_string_literal: true

class OcmAT0560 < Formula
  desc "The OCM CLI makes it easy to create component versions and embed them in build processes."
  homepage "https://ocm.software/"
  version "0.56.0"

  on_macos do
    on_intel do
      url "https://github.com/open-component-model/ocm/releases/download/v0.56.0/ocm-0.56.0-darwin-amd64.tar.gz"
      sha256 "9665915f5fc16e2e55bd023dc5844fde88034db4796e984f2dd49cb940261c10"

      def install
        bin.install "ocm"
      end
    end
    on_arm do
      url "https://github.com/open-component-model/ocm/releases/download/v0.56.0/ocm-0.56.0-darwin-arm64.tar.gz"
      sha256 "570969852c6832b8c3777cc0d749a939564885889c8443636606925ce1dddb59"

      def install
        bin.install "ocm"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/open-component-model/ocm/releases/download/v0.56.0/ocm-0.56.0-linux-amd64.tar.gz"
        sha256 "7a37e18666843a8f62f98d9f10ecf2990f7e88aa0718d2de03dea722277c34b0"

        def install
          bin.install "ocm"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/open-component-model/ocm/releases/download/v0.56.0/ocm-0.56.0-linux-arm64.tar.gz"
        sha256 "3b76fe202d0c45b6b416e6c477c9b6f16efb8ee4d7886963b58900f7796f1ad7"

        def install
          bin.install "ocm"
        end
      end
    end
  end

  test do
    system "#{bin}/ocm --version"
  end
end
