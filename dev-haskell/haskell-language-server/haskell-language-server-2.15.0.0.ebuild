# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

#hackport: flags: alternateNumberFormat:hls_plugins_alternate-number-format,cabal:hls_plugins_cabal,cabalfmt:hls_plugins_cabal-fmt,cabalgild:hls_plugins_cabal-gild,callHierarchy:hls_plugins_call-hierarchy,caseSplit:hls_plugins_case-split,changeTypeSignature:hls_plugins_change-type-signature,class:hls_plugins_class,codeRange:hls_plugins_code-range,eval:hls_plugins_eval,explicitFields:hls_plugins_explicit-fields,explicitFixity:hls_plugins_explicit-fixity,export:hls_plugins_export,fourmolu:hls_plugins_fourmolu,gadt:hls_plugins_gadt,hlint:hls_plugins_hlint,importLens:hls_plugins_import-lens,notes:hls_plugins_notes,ormolu:hls_plugins_ormolu,overloadedRecordDot:hls_plugins_overloaded-record-dot,plugin-tutorial:examples,pragmas:hls_plugins_pragmas,qualifyImportedNames:hls_plugins_qualify-imported-names,refactor:hls_plugins_refactor,rename:hls_plugins_rename,semanticTokens:hls_plugins_semantic-tokens,signatureHelp:hls_plugins_signature-help,splice:hls_plugins_splice,stan:hls_plugins_stan,stylishHaskell:hls_plugins_stylish-haskell,-dynamic,+ghc-lib,+ignore-plugins-ghc-bounds,-pedantic,-isolateCabalfmtTests,-isolateCabalGildTests,test-exe:ghcide-test-exe

CABAL_HACKAGE_REVISION=1

CABAL_FEATURES="lib profile haddock hoogle hscolour" # test-suite
inherit haskell-cabal

DESCRIPTION="LSP server for GHC"
HOMEPAGE="https://github.com/haskell/haskell-language-server#readme"

LICENSE="Apache-2.0"
SLOT="0/${PV}"
KEYWORDS="~amd64"
CABAL_CHDEPS=(
	'fourmolu        ^>= 0.14 || ^>= 0.15 || ^>= 0.16 || ^>=0.17 || ^>=0.18 || ^>=0.19 || ^>=0.20' 'fourmolu >= 0.14'
	'ormolu          ^>=0.5.3 || ^>= 0.6 || ^>= 0.7 || ^>=0.8' 'ormolu >=0.5.3'
)

# Disabled:
# - hls_plugins_stan: Depends on ghc >8.8.1 <=9.2.3 || >=9.4.0 <9.10.0
# - hls_plugins_case-split: Depends on ghc >=9.14
IUSE="
	examples
	ghcide-bench
	ghcide-bench-lib
	+ghcide-test-exe
	+hls_plugins_alternate-number-format
	+hls_plugins_cabal
	+hls_plugins_cabal-fmt
	+hls_plugins_cabal-gild
	+hls_plugins_call-hierarchy
	+hls_plugins_change-type-signature
	+hls_plugins_class
	+hls_plugins_code-range
	+hls_plugins_eval
	+hls_plugins_explicit-fields
	+hls_plugins_explicit-fixity
	+hls_plugins_export
	hls_plugins_fourmolu
	+hls_plugins_gadt
	hls_plugins_hlint
	+hls_plugins_import-lens
	+hls_plugins_notes
	hls_plugins_ormolu
	+hls_plugins_overloaded-record-dot
	+hls_plugins_pragmas
	+hls_plugins_qualify-imported-names
	+hls_plugins_refactor
	+hls_plugins_rename
	+hls_plugins_semantic-tokens
	+hls_plugins_signature-help
	+hls_plugins_splice
	hls_plugins_stylish-haskell
"

REQUIRED_USE="
	ghcide-bench? ( ghcide-bench-lib )
	hls_plugins_rename? ( hls_plugins_refactor )
	hls_plugins_splice? ( hls_plugins_refactor )
	hls_plugins_gadt? ( hls_plugins_refactor )
"

RESTRICT="test" # Depends on masked ghcide-test-utils

PATCHES=(
	"${FILESDIR}/${PN}-2.15.0.0-add-bench-flags.patch"
)

CABAL_TEST_REQUIRED_BINS=(
	haskell-language-server
)

# Disabled:
# hls_plugins_stan? ( )
# hls_plugins_case-split? (
# 	>=dev-haskell/ghc-exactprint-1.14.1.0
# 	dev-haskell/lens:=[profile?]
# 	dev-haskell/syb:=[profile?]
# )
RDEPEND="
	dev-haskell/aeson:=[profile?]
	dev-haskell/aeson-pretty:=[profile?]
	>=dev-haskell/cabal-add-0.2:=[profile?] <dev-haskell/cabal-add-0.3:=[profile?]
	dev-haskell/data-default:=[profile?]
	>=dev-haskell/extra-1.7.4:=[profile?]
	~dev-haskell/ghcide-2.15.0.0:=[profile?]
	>=dev-haskell/githash-0.1.6.1:=[profile?]
	dev-haskell/hie-bios:=[profile?]
	~dev-haskell/hls-plugin-api-2.15.0.0:=[profile?]
	>=dev-haskell/lsp-2.8:=[profile?] <dev-haskell/lsp-2.9
	>=dev-haskell/lsp-types-2.4:=[profile?] <dev-haskell/lsp-types-2.5
	dev-haskell/markdown-unlit:=[profile?]
	dev-haskell/optparse-applicative:=[profile?]
	dev-haskell/optparse-simple:=[profile?]
	>=dev-haskell/prettyprinter-1.7:=[profile?]
	dev-haskell/process:=[profile?]
	dev-haskell/text:=[profile?]
	dev-haskell/text-rope:=[profile?]
	dev-haskell/unliftio-core:=[profile?]
	>=dev-lang/ghc-9.6:=
	examples? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
	)
	ghcide-bench? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/hls-graph:=[profile?]
		dev-haskell/hls-test-utils:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/lsp-test:=[profile?]
		dev-haskell/safe-exceptions:=[profile?]
		dev-util/shake:=[profile?]
		>=dev-haskell/tasty-hunit-0.10:=[profile?]
	)
	ghcide-bench-lib? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/async:=[profile?]
		dev-haskell/ghcide[executable]
		dev-haskell/hashable:=[profile?]
		dev-haskell/hls-test-utils:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/lsp-test:=[profile?]
		dev-haskell/parser-combinators:=[profile?]
		dev-haskell/row-types:=[profile?]
		dev-haskell/safe-exceptions:=[profile?]
		dev-haskell/table-layout:=[profile?]
		dev-util/shake:=[profile?]
	)
	hls_plugins_alternate-number-format? (
		dev-haskell/hls-graph:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/syb:=[profile?]
	)
	hls_plugins_cabal? (
		>=dev-haskell/cabal-syntax-3.7:=[profile?]
		dev-haskell/hashable:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		>=dev-haskell/regex-tdfa-1.3.1:=[profile?] <dev-haskell/regex-tdfa-1.4
		dev-haskell/text-rope:=[profile?]
		>=dev-haskell/unordered-containers-0.2.10:=[profile?]
	)
	hls_plugins_cabal-fmt? (
		dev-haskell/lens:=[profile?]
		dev-haskell/process-extras:=[profile?]
	)
	hls_plugins_cabal-gild? (
		>=dev-haskell/cabal-gild-1.3
		dev-haskell/process-extras:=[profile?]
	)
	hls_plugins_call-hierarchy? (
		dev-haskell/aeson:=[profile?]
		>=dev-haskell/hiedb-0.8:=[profile?] <dev-haskell/hiedb-0.9
		dev-haskell/lens:=[profile?]
		dev-haskell/sqlite-simple:=[profile?]
	)
	hls_plugins_change-type-signature? (
		dev-haskell/regex-tdfa:=[profile?]
		dev-haskell/syb:=[profile?]
	)
	hls_plugins_class? (
		dev-haskell/aeson:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		>=dev-haskell/ghc-exactprint-1.5:=[profile?] <dev-haskell/ghc-exactprint-1.15.0.0
		dev-haskell/lens:=[profile?]
	)
	hls_plugins_code-range? (
		dev-haskell/hashable:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/semigroupoids:=[profile?]
		dev-haskell/vector:=[profile?]
	)
	hls_plugins_eval? (
		dev-haskell/aeson:=[profile?]
		>=dev-haskell/diff-0.5:=[profile?]
		dev-haskell/dlist:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		>=dev-haskell/megaparsec-9:=[profile?]
		>=dev-haskell/parser-combinators-1.2:=[profile?]
		dev-haskell/unliftio:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
	)
	hls_plugins_explicit-fields? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/lens:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/syb:=[profile?]
	)
	hls_plugins_explicit-fixity? (
		dev-haskell/hashable:=[profile?]
	)
	hls_plugins_export? (
		dev-haskell/lens:=[profile?]
		dev-haskell/text-rope:=[profile?]
	)
	hls_plugins_fourmolu? (
		>=dev-haskell/fourmolu-0.14:=[profile?] <dev-haskell/fourmolu-0.22
		dev-haskell/lens:=[profile?]
		>=dev-haskell/process-extras-0.7.1:=[profile?]
		dev-haskell/yaml:=[profile?]
	)
	hls_plugins_gadt? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/ghc-exactprint:=[profile?]
		dev-haskell/lens:=[profile?]
	)
	hls_plugins_hlint? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/apply-refact:=[profile?]
		dev-haskell/hashable:=[profile?]
		dev-haskell/ghc-lib-parser:=[profile?]
		dev-haskell/ghc-lib-parser-ex:=[profile?]
		>=dev-haskell/hlint-3.5:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/refact:=[profile?]
		dev-haskell/regex-tdfa:=[profile?]
		dev-haskell/temporary:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
	)
	hls_plugins_import-lens? (
		dev-haskell/aeson:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
	)
	hls_plugins_notes? (
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		>=dev-haskell/regex-tdfa-1.3.1:=[profile?]
		dev-haskell/text-rope:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
	)
	hls_plugins_ormolu? (
		dev-haskell/extra:=[profile?]
		>=dev-haskell/ormolu-0.5.3:=[profile?] <dev-haskell/ormolu-0.10
		>=dev-haskell/process-extras-0.7.1:=[profile?]
	)
	hls_plugins_overloaded-record-dot? (
		dev-haskell/aeson:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/syb:=[profile?]
	)
	hls_plugins_pragmas? (
		dev-haskell/fuzzy:=[profile?]
		dev-haskell/lens:=[profile?]
	)
	hls_plugins_qualify-imported-names? (
		dev-haskell/dlist:=[profile?]
		dev-haskell/lens:=[profile?]
	)
	hls_plugins_refactor? (
		dev-haskell/c2hs
		dev-haskell/data-default:=[profile?]
		dev-haskell/dlist:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/parser-combinators:=[profile?]
		dev-haskell/regex-applicative:=[profile?]
		dev-haskell/regex-tdfa:=[profile?]
		dev-haskell/syb:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
		|| (
			<dev-haskell/ghc-exactprint-1
			>=dev-haskell/ghc-exactprint-1.4
		)
		dev-haskell/ghc-exactprint:=[profile?]
	)
	hls_plugins_rename? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/hashable:=[profile?]
		>=dev-haskell/hiedb-0.8:=[profile?] <dev-haskell/hiedb-0.9
		dev-haskell/hie-compat:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/mod:=[profile?]
		dev-haskell/syb:=[profile?]
		dev-haskell/text-rope:=[profile?]
		dev-haskell/unordered-containers:=[profile?]
	)
	hls_plugins_semantic-tokens? (
		dev-haskell/data-default:=[profile?]
		dev-haskell/dlist:=[profile?]
		~dev-haskell/hls-graph-2.15.0.0:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/stm-containers:=[profile?]
		dev-haskell/text-rope:=[profile?]
	)
	hls_plugins_splice? (
		dev-haskell/aeson:=[profile?]
		dev-haskell/foldl:=[profile?]
		dev-haskell/ghc-exactprint:=[profile?]
		dev-haskell/lens:=[profile?]
		dev-haskell/syb:=[profile?]
	)
	hls_plugins_stylish-haskell? (
		>=dev-haskell/stylish-haskell-0.12:=[profile?] <dev-haskell/stylish-haskell-0.16
	)
"
DEPEND="${RDEPEND}
	>=dev-haskell/cabal-2.4.0.1
"
BDEPEND="
	~dev-haskell/hls-test-utils-2.15.0.0
	dev-haskell/lsp-test
	dev-util/shake
"
#	test? (
#		# Test deps must be rewritten
#	)

src_configure() {
	config_flags=(
		# Enabled plugins
		$(cabal_flag examples plugin-tutorial)
		$(cabal_flag hls_plugins_alternate-number-format alternateNumberFormat)
		$(cabal_flag hls_plugins_cabal cabal)
		$(cabal_flag hls_plugins_cabal-fmt cabalfmt)
		$(cabal_flag hls_plugins_cabal-gild cabalgild)
		$(cabal_flag hls_plugins_call-hierarchy callHierarchy)
		$(cabal_flag hls_plugins_change-type-signature changeTypeSignature)
		$(cabal_flag hls_plugins_class class)
		$(cabal_flag hls_plugins_code-range codeRange)
		$(cabal_flag hls_plugins_eval eval)
		$(cabal_flag hls_plugins_explicit-fields explicitFields)
		$(cabal_flag hls_plugins_explicit-fixity explicitFixity)
		$(cabal_flag hls_plugins_export export)
		$(cabal_flag hls_plugins_fourmolu fourmolu)
		$(cabal_flag hls_plugins_gadt gadt)
		$(cabal_flag hls_plugins_hlint hlint)
		$(cabal_flag hls_plugins_import-lens importLens)
		$(cabal_flag hls_plugins_notes notes)
		$(cabal_flag hls_plugins_ormolu ormolu)
		$(cabal_flag hls_plugins_overloaded-record-dot overloadedRecordDot)
		$(cabal_flag hls_plugins_pragmas pragmas)
		$(cabal_flag hls_plugins_qualify-imported-names qualifyImportedNames)
		$(cabal_flag hls_plugins_refactor refactor)
		$(cabal_flag hls_plugins_rename rename)
		$(cabal_flag hls_plugins_semantic-tokens semanticTokens)
		$(cabal_flag hls_plugins_signature-help signatureHelp)
		$(cabal_flag hls_plugins_splice splice)
		$(cabal_flag hls_plugins_stylish-haskell stylishhaskell)

		# Test flags
		$(cabal_flag ghcide-bench)
		$(cabal_flag ghcide-bench-lib)
		$(cabal_flag ghcide-test-exe test-exe)

		# Disabled plugins
		--flag=-caseSplit
		--flag=-stan

		# Unwanted misc flags
		--flag=-dynamic
		--flag=ghc-lib
		--flag=ignore-plugins-ghc-bounds
		--flag=-pedantic
		--flag=-isolateCabalfmtTests
		--flag=-isolateCabalGildTests
	)

	haskell-cabal_src_configure "${config_flags[@]}"
}
