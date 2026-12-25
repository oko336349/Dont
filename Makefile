TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e

include $(THEOS)/makefiles/common.mk

LIBRARY_NAME := SayyidHusseinMenu

SayyidHusseinMenu_FILES := Tweak.m SHMenuManager.m SHAudioEngine.m SHOpusDecoder.m SHSettingsManager.m
SayyidHusseinMenu_CFLAGS := -fobjc-arc -Wno-deprecated-declarations -Wno-error -I$(CURDIR)/opus-ios/include
SayyidHusseinMenu_LDFLAGS := $(CURDIR)/opus-ios/lib/libopus.a
SayyidHusseinMenu_FRAMEWORKS := Foundation UIKit AVFoundation AudioToolbox CoreAudio

include $(THEOS_MAKE_PATH)/library.mk
