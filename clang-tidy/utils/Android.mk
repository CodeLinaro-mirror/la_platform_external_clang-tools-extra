LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyUtils
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  DeclRefExprUtils.cpp \
  FixItHintUtils.cpp \
  HeaderFileExtensionsUtils.cpp \
  HeaderGuard.cpp \
  IncludeInserter.cpp \
  IncludeSorter.cpp \
  LexerUtils.cpp \
  TypeTraits.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \

include $(BUILD_HOST_STATIC_LIBRARY)
