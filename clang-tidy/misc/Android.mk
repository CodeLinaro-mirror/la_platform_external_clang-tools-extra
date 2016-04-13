LOCAL_PATH:= $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := libclangTidyMiscModule
LOCAL_MODULE_CLASS := STATIC_LIBRARIES

include $(LOCAL_PATH)/../Android.common.mk

LOCAL_SRC_FILES := \
  ArgumentCommentCheck.cpp \
  AssertSideEffectCheck.cpp \
  AssignOperatorSignatureCheck.cpp \
  BoolPointerImplicitConversionCheck.cpp \
  InaccurateEraseCheck.cpp \
  InefficientAlgorithmCheck.cpp \
  MacroParenthesesCheck.cpp \
  MacroRepeatedSideEffectsCheck.cpp \
  MiscTidyModule.cpp \
  MoveConstantArgumentCheck.cpp \
  MoveConstructorInitCheck.cpp \
  NewDeleteOverloadsCheck.cpp \
  NoexceptMoveConstructorCheck.cpp \
  NonCopyableObjects.cpp \
  SizeofContainerCheck.cpp \
  StaticAssertCheck.cpp \
  StringIntegerAssignmentCheck.cpp \
  SwappedArgumentsCheck.cpp \
  ThrowByValueCatchByReferenceCheck.cpp \
  UndelegatedConstructor.cpp \
  UnusedAliasDeclsCheck.cpp \
  UnusedParametersCheck.cpp \
  UnusedRAIICheck.cpp \
  UniqueptrResetReleaseCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyUtils \

include $(BUILD_HOST_STATIC_LIBRARY)
