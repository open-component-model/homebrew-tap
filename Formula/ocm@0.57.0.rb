# typed: false
# frozen_string_literal: true

class OcmAT0570 < Formula
  desc "The OCM CLI makes it easy to create component versions and embed them in build processes."
  homepage "https://ocm.software/"
  version "0.57.0"

  on_macos do
    on_intel do
      url "https://github.com/open-component-model/ocm/releases/download/v0.57.0/ocm-0.57.0-darwin-amd64.tar.gz"
      sha256 "58f51afa8fbc00810c4cd63946ac8a68202fc494b36444cb9daa7ff9f7475bab"

      def install
        bin.install "ocm"
      end
    end
    on_arm do
      url "https://github.com/open-component-model/ocm/releases/download/v0.57.0/ocm-0.57.0-darwin-arm64.tar.gz"
      sha256 "2cfcfd77ae9cc7e7275bdcabe8c68bbc5f35a388e851f016516206dfeb97b8ef"

      def install
        bin.install "ocm"
      end
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/open-component-model/ocm/releases/download/v0.57.0/ocm-0.57.0-linux-amd64.tar.gz"
        sha256 "3606a43d77cf36cfb8b55692164c6ec8da4163cdec0df4e2ca58556e4097e5dc"

        def install
          bin.install "ocm"
        end
      end
    end
    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://github.com/open-component-model/ocm/releases/download/v0.57.0/ocm-0.57.0-linux-arm64.tar.gz"
        sha256 "c8965e687923e03fc5be01b2a64eb1639c7ab41f3e77de7458bd3d7d7768af42"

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
