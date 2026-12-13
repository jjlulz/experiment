TARGET := iphone:clang:latest:12.0
ARCHS = arm64
THEOS_PACKAGE_SCHEME =
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Clock
Clock_FILES = Tweak.x Shared/LGGlassKit.x Shared/LGLiveBackdropView.m Shared/LGSharedSupport.m
Clock_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-unguarded-availability-new
Clock_FRAMEWORKS = UIKit Foundation CoreGraphics CoreText QuartzCore CoreMotion
Clock_LIBRARIES = notify
Clock_INSTALL_PATH = /Library/MobileSubstrate/DynamicLibraries

include $(THEOS_MAKE_PATH)/tweak.mk
