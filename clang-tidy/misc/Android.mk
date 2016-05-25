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
  DefinitionsInHeadersCheck.cpp \
  ForwardDeclarationNamespaceCheck.cpp \
  InaccurateEraseCheck.cpp \
  IncorrectRoundings.cpp \
  InefficientAlgorithmCheck.cpp \
  MacroParenthesesCheck.cpp \
  MacroRepeatedSideEffectsCheck.cpp \
  MiscTidyModule.cpp \
  MisplacedWideningCastCheck.cpp \
  MoveConstantArgumentCheck.cpp \
  MoveConstructorInitCheck.cpp \
  NewDeleteOverloadsCheck.cpp \
  NoexceptMoveConstructorCheck.cpp \
  NonCopyableObjects.cpp \
  SizeofContainerCheck.cpp \
  StaticAssertCheck.cpp \
  StringIntegerAssignmentCheck.cpp \
  SuspiciousSemicolonCheck.cpp \
  SwappedArgumentsCheck.cpp \
  ThrowByValueCatchByReferenceCheck.cpp \
  UndelegatedConstructor.cpp \
  UniqueptrResetReleaseCheck.cpp \
  UnusedAliasDeclsCheck.cpp \
  UnusedParametersCheck.cpp \
  UnusedRAIICheck.cpp \
  VirtualNearMissCheck.cpp \

LOCAL_STATIC_LIBRARIES := \
  libclangAST \
  libclangASTMatchers \
  libclangBasic \
  libclangLex \
  libclangTidy \
  libclangTidyUtils \

include $(BUILD_HOST_STATIC_LIBRARY)
