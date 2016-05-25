LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyCppCoreGuidelinesModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  CppCoreGuidelinesTidyModule.cpp \
  ProBoundsArrayToPointerDecayCheck.cpp \
  ProBoundsConstantArrayIndexCheck.cpp \
  ProBoundsPointerArithmeticCheck.cpp \
  ProTypeConstCastCheck.cpp \
  ProTypeCstyleCastCheck.cpp \
  ProTypeMemberInitCheck.cpp \
  ProTypeReinterpretCastCheck.cpp \
  ProTypeStaticCastDowncastCheck.cpp \
  ProTypeUnionAccessCheck.cpp \
  ProTypeVarargCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyMiscModule \
  libclangTidyUtils \
  libclangTooling \

include $(BUILD_HOST_STATIC_LIBRARY)
