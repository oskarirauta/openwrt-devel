include $(TOPDIR)/rules.mk

PKG_NAME:=libusb-compat-dev
PKG_RELEASE:=2
PKG_SRC:=libusb-compat
PKG_PATH:=feeds/packages/libusb-compat

include ../header-package.mk
include $(INCLUDE_DIR)/package.mk

define Package/libusb-compat-dev
  SECTION:=Devel
  CATEGORY:=Development
  SUBMENU:=Development headers
  TITLE:=libusb-compat headers
  DEPENDS:=+libusb-compat
endef

define Package/libusb-compat-dev-static-libraries
  SECTION:=Devel
  CATEGORY:=Development
  SUBMENU:=Development headers
  TITLE:=libusb compat static libraries
  DEPENDS:=+libusb-compat-dev
endef

define Build/Prepare
endef

define Build/Configure
endef

define Build/Compile
endef

define Package/libusb-compat-dev/install
	$(INSTALL_DIR) $(1)/usr/bin $(1)/usr/include $(1)/usr/lib $(1)/usr/lib/pkgconfig
	$(INSTALL_BIN) $(PKG_INSTALL_DIR)/usr/bin/libusb-config $(1)/usr/bin/
	cp $(PKG_INSTALL_DIR)/usr/include/usb.h $(1)/usr/include
	cp $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/libusb.pc $(1)/usr/lib/pkgconfig/
	ln -s libusb-0.1.so.4 $(1)/usr/lib/libusb.so
endef

define Package/libusb-compat-dev-static-libraries/install
	$(INSTALL_DIR) $(1)/usr/lib
	cp $(PKG_INSTALL_DIR)/usr/lib/libusb.a $(1)/usr/lib/
endef

$(eval $(call BuildPackage,libusb-compat-dev))
$(eval $(call BuildPackage,libusb-compat-dev-static-libraries))
