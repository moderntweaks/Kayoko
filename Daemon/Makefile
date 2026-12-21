TOOL_NAME = kayokod
kayokod_FILES = KayokoDaemon.m ../Manager/PasteboardManager.m ../Manager/PasteboardItem.m $(wildcard ../Utils/*.m)
kayokod_CFLAGS = -fobjc-arc
kayokod_FRAMEWORKS = UIKit
kayokod_INSTALL_PATH = /usr/libexec
kayokod_CODESIGN_FLAGS = -Sentitlements.plist

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tool.mk
