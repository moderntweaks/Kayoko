export ARCHS = arm64 arm64e
ifneq ($(filter rootless roothide,$(THEOS_PACKAGE_SCHEME)),)
# Rootless and RootHide builds use the iOS 16.5 SDK that Theos ships.
export TARGET = iphone:clang:16.5:15.0
else
export TARGET = iphone:clang:14.4:14.0
endif

INSTALL_TARGET_PROCESSES = SpringBoard Preferences
SUBPROJECTS = Tweak/Core Tweak/Helper Daemon Preferences

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/aggregate.mk

ifeq ($(THEOS_PACKAGE_SCHEME), rootless)
stage::
	plutil -replace Program -string $(THEOS_PACKAGE_INSTALL_PREFIX)/usr/libexec/kayokod $(THEOS_STAGING_DIR)/Library/LaunchDaemons/codes.aurora.kayokod.plist
endif
