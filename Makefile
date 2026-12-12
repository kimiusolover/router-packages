.PHONY: check test-router-dslite-ip6tnl test-router-dslite-discovery test-router-dslite test-tiny-plan test-source-lock test-ax23v-entrypoint test-router-prefix test-router-ipv6-nat test-systemd-recipe build-% build-ax23v-%

check:
	bash ./packaging/check

test-tiny-plan:
	bash ./packaging/test-tiny-plan

test-source-lock:
	bash ./packaging/test-source-lock

test-systemd-recipe:
	bash ./packaging/test-systemd-recipe

test-ax23v-entrypoint:
	bash ./packaging/test-ax23v-entrypoint

test-router-prefix:
	bash ./packaging/test-router-prefix

test-router-ipv6-nat:
	bash ./packaging/test-router-ipv6-nat

build-%:
	bash ./packaging/build-package "$*"

build-ax23v-%:
	bash ./packaging/build-ax23v-package "$*"

.PHONY: test-preview-package
test-preview-package:
	python3 ./packaging/test-preview-package

test-router-dslite-ip6tnl:
	bash ./packaging/test-router-dslite-ip6tnl

test-router-dslite-discovery:
	bash ./packaging/test-router-dslite-discovery

test-router-dslite:
	bash ./packaging/test-router-dslite
