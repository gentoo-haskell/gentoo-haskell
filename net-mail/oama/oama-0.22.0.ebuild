# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CABAL_FEATURES="lib profile haddock hoogle hscolour"
inherit haskell-cabal optfeature shell-completion

DESCRIPTION="OAuth credential MAnager, provides OAuth2 tokens for mail clients"
HOMEPAGE="https://github.com/pdobsan/oama"
SRC_URI="https://github.com/pdobsan/oama/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0/${PV}"
KEYWORDS="~amd64"
IUSE="gpgme keyring"

PATCHES=(
	"${FILESDIR}/${P}-no-githash.patch"
	"${FILESDIR}/${P}-no-multilinestrings.patch"
)

RDEPEND="
	dev-haskell/aeson:=[profile?]
	dev-haskell/base64-bytestring:=[profile?]
	dev-haskell/cryptohash-sha256:=[profile?]
	dev-haskell/hsyslog:=[profile?]
	dev-haskell/http-conduit:=[profile?]
	dev-haskell/http-types:=[profile?]
	dev-haskell/mtl:=[profile?]
	dev-haskell/network:=[profile?]
	dev-haskell/network-uri:=[profile?]
	dev-haskell/optparse-applicative:=[profile?]
	dev-haskell/pretty-simple:=[profile?]
	dev-haskell/random:=[profile?]
	dev-haskell/streaming-commons:=[profile?]
	dev-haskell/string-qq:=[profile?]
	dev-haskell/strings:=[profile?]
	dev-haskell/text:=[profile?]
	>=dev-haskell/twain-2.2.0.1:=[profile?]
	dev-haskell/utf8-string:=[profile?]
	dev-haskell/warp:=[profile?]
	dev-haskell/yaml:=[profile?]
	>=dev-lang/ghc-9.4:=
	gpgme? ( dev-haskell/h-gpgme:=[profile?] )
	keyring? (
		dev-haskell/gi-gio:=[profile?]
		dev-haskell/gi-secret:=[profile?]
	)
"
DEPEND="${RDEPEND}"
BDEPEND=">=dev-haskell/cabal-3.4"

src_prepare() {
	# Nothing in oama.cabal needs a cabal-version newer than what older
	# GHC-bundled Cabal libraries support.
	sed -i -e 's/^cabal-version:.*/cabal-version:      3.0/' oama.cabal || die

	haskell-cabal_src_prepare
}

src_configure() {
	haskell-cabal_src_configure \
		$(cabal_flag gpgme lib-gpgme) \
		$(cabal_flag keyring lib-gisecret)
}

src_install() {
	haskell-cabal_src_install

	dodoc README.md configs/*

	newbashcomp completions/oama.bash oama
	newzshcomp completions/oama.zsh _oama
	dofishcomp completions/oama.fish
}

pkg_postinst() {
	use gpgme || optfeature "GPG encrypted credential storage" app-crypt/gnupg
	use keyring || optfeature "Secret Service (keyring) credential storage" app-crypt/libsecret
}
