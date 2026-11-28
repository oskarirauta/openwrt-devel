include $(TOPDIR)/rules.mk

PKG_NAME:=libusb-dev
PKG_SRC:=libusb
PKG_PATH:=libs/libusb

include ../header-package.mk
include $(INCLUDE_DIR)/package.mk

define Package/libusb-1.0-dev
  SECTION:=Devel
  CATEGORY:=Development
  SUBMENU:=Development headers
  TITLE:=libusb headers
  DEPENDS:=+libusb-1.0
endef

define Package/libusb-1.0-dev-static-libraries
  SECTION:=Devel
  CATEGORY:=Development
  SUBMENU:=Development headers
  TITLE:=libusb static libraries
  DEPENDS:=+libusb-1.0-dev
endef

define Build/Prepare
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/libusb-1.0-dev/install
	$(INSTALL_DIR) $(1)/usr/include $(1)/usr/include/libusb-1.0 $(1)/usr/lib $(1)/usr/lib/pkgconfig
	cp $(PKG_INSTALL_DIR)/usr/include/libusb-1.0/libusb.h $(1)/usr/include/libusb-1.0/
	cp $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libusb-1.0.pc $(1)/usr/lib/pkgconfig/
endef

define Package/libusb-1.0-dev-static-libraries/install
	$(INSTALL_DIR) $(1)/usr/lib
	cp $(PKG_INSTALL_DIR)/usr/lib/libusb-1.0.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libusb-1.0-dev))
$(eval $(call BuildPackage,libusb-1.0-dev-static-libraries))
