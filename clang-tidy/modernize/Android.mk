LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyModernizeModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  DeprecatedHeadersCheck.cpp \
  LoopConvertCheck.cpp \
  LoopConvertUtils.cpp \
  MakeUniqueCheck.cpp \
  ModernizeTidyModule.cpp \
  PassByValueCheck.cpp \
  RawStringLiteralCheck.cpp \
  RedundantVoidArgCheck.cpp \
  ReplaceAutoPtrCheck.cpp \
  ShrinkToFitCheck.cpp \
  UseAutoCheck.cpp \
  UseDefaultCheck.cpp \
  UseNullptrCheck.cpp \
  UseOverrideCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyReadabilityModule \
  libclangTidyUtils \

include $(BUILD_HOST_STATIC_LIBRARY)
