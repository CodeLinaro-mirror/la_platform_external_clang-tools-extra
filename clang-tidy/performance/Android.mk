LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyPerformanceModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  FasterStringFindCheck.cpp \
  ForRangeCopyCheck.cpp \
  ImplicitCastInLoopCheck.cpp \
  PerformanceTidyModule.cpp \
  UnnecessaryCopyInitialization.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyUtils \

include $(BUILD_HOST_STATIC_LIBRARY)
