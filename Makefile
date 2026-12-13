
TARGET := iphone:clang:latest:12.0
ARCHS = arm64
THEOS_PACKAGE_SCHEME =

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Clock
Clock_FILES = Tweak.x Shared/LGGlassKit.x Shared/LGLiveBackdropView.m Shared/LGSharedSupport.m
Clock_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unguarded-availability-new
Clock_FRAMEWORKS = UIKit Foundation CoreGraphics CoreText QuartzCore CoreMotion
Clock_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

BUNDLE_NAME = ClockPrefs
ClockPrefs_FILES = Prefs/ClockRootListController.m
ClockPrefs_CFLAGS = -fobjc-arc
ClockPrefs_FRAMEWORKS = UIKit CoreFoundation
ClockPrefs_INSTALL_PATH = /Library/PreferenceBundles

ClockPrefs_LDFLAGS = -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk
