PKG_NAME?=$(PKG_SRC)-dev
PKG_RELEASE?=1
PKG_MAKEFILE_DIR?=$(TOPDIR)/package/$(PKG_PATH)
PKG_SRC_VERSION?=$(shell grep -E "PKG_VERSION:=" $(PKG_MAKEFILE_DIR)/Makefile | head -n 1 | cut -d "=" -f 2)
PKG_SRC_DATE?=$(shell grep -E "PKG_SOURCE_DATE:=" $(PKG_MAKEFILE_DIR)/Makefile | head -n 1 | cut -d "=" -f 2)
PKG_SRC_SHORT_DATE?=$(shell grep -E "PKG_SOURCE_DATE:=" $(PKG_MAKEFILE_DIR)/Makefile | head -n 1 | cut -d "=" -f 2 | sed 's/-//g')
PKG_SRC_COMMIT?=$(shell grep -E "PKG_SOURCE_VERSION:=" $(PKG_MAKEFILE_DIR)/Makefile | head -n 1 | cut -d "=" -f 2)
PKG_SRC_SHORT_COMMIT?=$(shell grep -E "PKG_SOURCE_VERSION:=" $(PKG_MAKEFILE_DIR)/Makefile | head -n 1 | cut -d "=" -f 2 | head -c 8)

ifneq ($(PKG_SRC_COMMIT),)
  ifeq ($(PKG_SRC_VERSION),)
    PKG_SRC_VERSION := $(if $(PKG_SRC_DATE),$(subst -,.,$(PKG_SRC_DATE)),0)~$(call version_abbrev,$(PKG_SRC_SHORT_COMMIT))
  endif
endif

# Variant support.
#
# When the source package declares build variants, its build directory is
# $(BUILD_DIR)/$(PKG_SRC)-$(VARIANT)/$(PKG_SRC)-$(VERSION) instead of the plain
# $(BUILD_DIR)/$(PKG_SRC)-$(VERSION). PKG_SRC_VARIANTS collects every
# "package name = variant name" pair declared in the source Makefile, and
# PKG_SRC_VARIANT picks the variant whose package is selected in .config.
# A dev package may override either one if the automatic detection is not
# sufficient. Setting PKG_SRC_VARIANT to "none" forces a variantless path.
PKG_SRC_VARIANTS?=$(shell awk ' \
	/^[ \t]*define[ \t]+Package\// { p = $$2; sub(/^Package\//, "", p); next } \
	/^[ \t]*VARIANT[ \t]*:?=/ { \
		if (p == "") next; \
		v = $$0; sub(/^[ \t]*VARIANT[ \t]*:?=[ \t]*/, "", v); sub(/[ \t]+$$/, "", v); \
		if (v != "") print p "=" v; \
	}' $(PKG_MAKEFILE_DIR)/Makefile)

PKG_SRC_VARIANT?=$(firstword \
	$(foreach v,$(PKG_SRC_VARIANTS), \
		$(if $(filter m y,$(CONFIG_PACKAGE_$(firstword $(subst =, ,$(v))))), \
			$(word 2,$(subst =, ,$(v))))) \
	$(word 2,$(subst =, ,$(firstword $(PKG_SRC_VARIANTS)))))

PKG_SRC_BUILD_VARIANT:=$(filter-out none,$(PKG_SRC_VARIANT))

PKG_SRC_DIR?=$(BUILD_DIR)/$(if $(PKG_SRC_BUILD_VARIANT),$(PKG_SRC)-$(PKG_SRC_BUILD_VARIANT)/)$(PKG_SRC)$(if $(PKG_VERSION),-$(PKG_VERSION))
PKG_SRC_INSTALL_DIR?=$(PKG_SRC_DIR)/ipkg-install
PKG_VERSION?=$(PKG_SRC_VERSION)
PKG_SOURCE_DATE?=$(PKG_SRC_DATE)
PKG_SOURCE_VERSION?=$(PKG_SRC_COMMIT)
PKG_INSTALL_DIR:=$(PKG_SRC_INSTALL_DIR)
