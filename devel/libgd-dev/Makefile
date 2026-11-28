include $(TOPDIR)/rules.mk

PKG_NAME:=libgd-dev
PKG_RELEASE:=2
PKG_SRC:=libgd
PKG_PATH:=feeds/packages/libgd

include ../header-package.mk
include $(INCLUDE_DIR)/package.mk

define Package/libgd-dev
  SECTION:=Devel
  CATEGORY:=Development
  SUBMENU:=Development headers
  TITLE:=The GD graphics library development headers
  DEPENDS:=+libgd
endef

define Build/Prepare
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/libgd-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/lib $(1)/usr/lib/pkgconfig
	cp $(PKG_INSTALL_DIR)/usr/include/*.h $(1)/usr/include
	cp $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/gdlib.pc $(1)/usr/lib/pkgconfig/
endef

$(eval $(call BuildPackage,libgd-dev))
