DEBUG = 0
FINALPACKAGE = 1
ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:14.0

include <LaTex>(THEOS)/makefiles/common.mk  TWEAK_NAME = NovaPlus NovaPlus_FILES = Tweak.m NovaPlus_FRAMEWORKS = UIKit CoreGraphics  include</LaTex>(THEOS_MAKE_PATH)/tweak.mk
