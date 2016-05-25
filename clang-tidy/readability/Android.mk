LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyReadabilityModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  BracesAroundStatementsCheck.cpp \
  ContainerSizeEmptyCheck.cpp \
  ElseAfterReturnCheck.cpp \
  FunctionSizeCheck.cpp \
  IdentifierNamingCheck.cpp \
  ImplicitBoolCastCheck.cpp \
  InconsistentDeclarationParameterNameCheck.cpp \
  NamedParameterCheck.cpp \
  NamespaceCommentCheck.cpp \
  ReadabilityTidyModule.cpp \
  RedundantControlFlowCheck.cpp \
  RedundantStringCStrCheck.cpp \
  RedundantStringInitCheck.cpp \
  RedundantSmartptrGetCheck.cpp \
  SimplifyBooleanExprCheck.cpp \
  UniqueptrDeleteReleaseCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTooling \

include $(BUILD_HOST_STATIC_LIBRARY)
