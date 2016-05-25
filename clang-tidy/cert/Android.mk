LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyCERTModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  CERTTidyModule.cpp \
  CommandProcessorCheck.cpp \
  FloatLoopCounter.cpp \
  SetLongJmpCheck.cpp \
  StaticObjectExceptionCheck.cpp \
  ThrownExceptionTypeCheck.cpp \
  VariadicFunctionDefCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyGoogleModule \
  libclangTidyMiscModule \
  libclangTidyUtils \

include $(BUILD_HOST_STATIC_LIBRARY)
