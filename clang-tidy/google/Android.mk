LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyGoogleModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  AvoidCStyleCastsCheck.cpp \
  ExplicitConstructorCheck.cpp \
  ExplicitMakePairCheck.cpp \
  GlobalNamesInHeadersCheck.cpp \
  GoogleTidyModule.cpp \
  IntegerTypesCheck.cpp \
  MemsetZeroLengthCheck.cpp \
  NonConstReferences.cpp \
  OverloadedUnaryAndCheck.cpp \
  StringReferenceMemberCheck.cpp \
  TodoCommentCheck.cpp \
  UnnamedNamespaceInHeaderCheck.cpp \
  UsingNamespaceDirectiveCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyReadabilityModule \

include $(BUILD_HOST_STATIC_LIBRARY)
