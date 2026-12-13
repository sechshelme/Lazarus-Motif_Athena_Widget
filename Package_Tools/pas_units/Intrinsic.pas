unit Intrinsic;

interface

uses
  ctypes, x, xlib;

{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}

const
  XtSpecificationRelease = 7;  
const
  XtCacheNone = $001;
  XtCacheAll = $002;
  XtCacheByDisplay = $003;
  XtCacheRefCount = $100;
Const
    XtAddress = 0;
    XtBaseOffset = 1;
    XtImmediate = 2;
    XtResourceString = 3;
    XtResourceQuark = 4;
    XtWidgetBaseOffset = 5;
    XtProcedureArg = 6;

const
  XtIMXEvent = 1;
  XtIMTimer = 2;
  XtIMAlternateInput = 4;
  XtIMSignal = 8;
  XtIMAll = ((XtIMXEvent or XtIMTimer) or XtIMAlternateInput) or XtIMSignal;
const
  XtVaNestedList = 'XtVaNestedList';
  XtVaTypedArg = 'XtVaTypedArg';
const
  XtUnspecifiedShellInt = -(1);
const
  XtCurrentDirectory = 'XtCurrentDirectory';
  XtDefaultForeground = 'XtDefaultForeground';
  XtDefaultBackground = 'XtDefaultBackground';
  XtDefaultFont = 'XtDefaultFont';
  XtDefaultFontSet = 'XtDefaultFontSet';


  // === IntrinsicP.h
const
  XT_VERSION = 11;
  XT_REVISION = 6;
  XtVersion = (11*1000)+6;
  XtVersionDontCheck = 0;
const
  XtCWQueryOnly = 1 shl 7;
  XtSMDontChange = 5;
const
  XtExposeCompressMultiple = 2;
  XtExposeCompressMaximal = 3;
  XtExposeGraphicsExpose = $10;
  XtExposeGraphicsExposeMerged = $20;
  XtExposeNoExpose = $40;
  XtExposeNoRegion = $80;

  // ========


type
  PString = ^TString;
  TString = Pchar;

type
  PBoolean = ^TBoolean;
  TBoolean = char;

  PXtArgVal = ^TXtArgVal;
  TXtArgVal = longint;

  PXtEnum = ^TXtEnum;
  TXtEnum = byte;

  PCardinal = ^TCardinal;
  TCardinal = dword;

  PDimension = ^TDimension;
  TDimension = word;

  PPosition = ^TPosition;
  TPosition = smallint;

  PXtPointer = ^TXtPointer;
  TXtPointer = pointer;

  POpaque = ^TOpaque;
  TOpaque = TXtPointer;

  TXtBoolean = TBoolean;
  TXtDimension = TDimension;
  TXtKeyCode = TKeyCode;
  TXtPosition = TPosition;
  TXtXtEnum = TXtEnum;

  PWidget = ^TWidget;
  TWidget = PWidgetRec;

  PWidgetList = ^TWidgetList;
  TWidgetList = PWidget;

  PWidgetClass = ^TWidgetClass;
  TWidgetClass = PWidgetClassRec;

  PCompositeWidget = ^TCompositeWidget;
  TCompositeWidget = PCompositeRec;

  PXtActionList = ^TXtActionList;
  TXtActionList = PXtActionsRec;

  PXtEventTable = ^TXtEventTable;
  TXtEventTable = PXtEventRec;

  PXtAppContext = ^TXtAppContext;
  TXtAppContext = PXtAppStruct;

  PXtValueMask = ^TXtValueMask;
  TXtValueMask = dword;

  PXtIntervalId = ^TXtIntervalId;
  TXtIntervalId = dword;

  PXtInputId = ^TXtInputId;
  TXtInputId = dword;

  PXtWorkProcId = ^TXtWorkProcId;
  TXtWorkProcId = dword;

  PXtSignalId = ^TXtSignalId;
  TXtSignalId = dword;

  PXtGeometryMask = ^TXtGeometryMask;
  TXtGeometryMask = dword;

  PXtGCMask = ^TXtGCMask;
  TXtGCMask = dword;

  PPixel = ^TPixel;
  TPixel = dword;

  PXtCacheType = ^TXtCacheType;
  TXtCacheType = longint;

  PXtTranslations = ^TXtTranslations;
  TXtTranslations = PTranslationData;

  PXtAccelerators = ^TXtAccelerators;
  TXtAccelerators = PTranslationData;

  PModifiers = ^TModifiers;
  TModifiers = dword;

  TXtActionProc = procedure (para1:TWidget; para2:PXEvent; para3:PString; para4:PCardinal);cdecl;

  PXtBoundActions = ^TXtBoundActions;
  TXtBoundActions = PXtActionProc;

  TXtActionsRec = record
      _string : TString;
      proc : TXtActionProc;
    end;
  PXtActionsRec = ^TXtActionsRec;

  TXtAddressMode =  Longint;
  PXtAddressMode = ^TXtAddressMode;

  TXtConvertArgRec = record
      address_mode : TXtAddressMode;
      address_id : TXtPointer;
      size : TCardinal;
    end;
  PXtConvertArgRec = ^TXtConvertArgRec;

  TXtConvertArgList = PXtConvertArgRec;
  PXtConvertArgList = ^TXtConvertArgList;

  TXtConvertArgProc = procedure (para1:TWidget; para2:PCardinal; para3:PXrmValue);cdecl;

  TXtWidgetGeometry = record
      request_mode : TXtGeometryMask;
      x : TPosition;
      y : TPosition;
      width : TDimension;
      height : TDimension;
      border_width : TDimension;
      sibling : TWidget;
      stack_mode : longint;
    end;
  PXtWidgetGeometry = ^TXtWidgetGeometry;

type
  TXtConverter = procedure (para1:PXrmValue; para2:PCardinal; para3:PXrmValue; para4:PXrmValue);cdecl;
  TXtTypeConverter = function (para1:PDisplay; para2:PXrmValue; para3:PCardinal; para4:PXrmValue; para5:PXrmValue;
               para6:PXtPointer):TBoolean;cdecl;
  TXtDestructor = procedure (para1:TXtAppContext; para2:PXrmValue; para3:TXtPointer; para4:PXrmValue; para5:PCardinal);cdecl;

  PXtCacheRef = ^TXtCacheRef;
  TXtCacheRef = TOpaque;

  PXtActionHookId = ^TXtActionHookId;
  TXtActionHookId = TOpaque;

  TXtActionHookProc = procedure (para1:TWidget; para2:TXtPointer; para3:TString; para4:PXEvent; para5:PString; 
                para6:PCardinal);cdecl;

  PXtBlockHookId = ^TXtBlockHookId;
  TXtBlockHookId = dword;

  TXtBlockHookProc = procedure (para1:TXtPointer);cdecl;
  TXtKeyProc = procedure (para1:PDisplay; para2:TXtKeyCode; para3:TModifiers; para4:PModifiers; para5:PKeySym);cdecl;
  TXtCaseProc = procedure (para1:PDisplay; para2:TKeySym; para3:PKeySym; para4:PKeySym);cdecl;
  TXtEventHandler = procedure (para1:TWidget; para2:TXtPointer; para3:PXEvent; para4:PBoolean);cdecl;

  PEventMask = ^TEventMask;
  TEventMask = dword;

  PXtListPosition = ^TXtListPosition;
  TXtListPosition =  Longint;
  Const
    XtListHead = 0;
    XtListTail = 1;

type
  PXtInputMask = ^TXtInputMask;
  TXtInputMask = dword;

const
  XtInputNoneMask = 0;  
  XtInputReadMask = 1 shl 0;  
  XtInputWriteMask = 1 shl 1;  
  XtInputExceptMask = 1 shl 2;  
type
  TXtTimerCallbackProc = procedure (para1:TXtPointer; para2:PXtIntervalId);cdecl;
  TXtInputCallbackProc = procedure (para1:TXtPointer; para2:Plongint; para3:PXtInputId);cdecl;
  TXtSignalCallbackProc = procedure (para1:TXtPointer; para2:PXtSignalId);cdecl;

  TArg = record
      name : TString;
      value : TXtArgVal;
    end;
  PArg = ^TArg;

  TArgList = PArg;
  PArgList = ^TArgList;

  PXtVarArgsList = ^TXtVarArgsList;
  TXtVarArgsList = TXtPointer;

  TXtCallbackProc = procedure (para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;

  TXtCallbackRec = record
      callback : TXtCallbackProc;
      closure : TXtPointer;
    end;
  PXtCallbackRec = ^TXtCallbackRec;
  TXtCallbackList = PXtCallbackRec;
  PXtCallbackList = ^TXtCallbackList;

  PXtCallbackStatus = ^TXtCallbackStatus;
  TXtCallbackStatus =  Longint;
  Const
    XtCallbackNoList = 0;
    XtCallbackHasNone = 1;
    XtCallbackHasSome = 2;
type
  PXtGeometryResult = ^TXtGeometryResult;
  TXtGeometryResult =  Longint;
  Const
    XtGeometryYes = 0;
    XtGeometryNo = 1;
    XtGeometryAlmost = 2;
    XtGeometryDone = 3;

type
  PXtGrabKind = ^TXtGrabKind;
  TXtGrabKind =  Longint;
  Const
    XtGrabNone = 0;
    XtGrabNonexclusive = 1;
    XtGrabExclusive = 2;

type
  PXtPopdownIDRec = ^TXtPopdownIDRec;
  TXtPopdownIDRec = record
      shell_widget : TWidget;
      enable_widget : TWidget;
    end;
  TXtPopdownID = PXtPopdownIDRec;
  PXtPopdownID = ^TXtPopdownID;

  TXtResource = record
      resource_name : TString;
      resource_class : TString;
      resource_type : TString;
      resource_size : TCardinal;
      resource_offset : TCardinal;
      default_type : TString;
      default_addr : TXtPointer;
    end;
  PXtResource = ^TXtResource;
  TXtResourceList = PXtResource;
  PXtResourceList = ^TXtResourceList;

  TXtResourceDefaultProc = procedure (para1:TWidget; para2:longint; para3:PXrmValue);cdecl;
  TXtLanguageProc = function (para1:PDisplay; para2:TString; para3:TXtPointer):TString;cdecl;
  TXtErrorMsgHandler = procedure (para1:TString; para2:TString; para3:TString; para4:TString; para5:PString;
                para6:PCardinal);cdecl;
  TXtErrorHandler = procedure (para1:TString);cdecl;
  TXtCreatePopupChildProc = procedure (para1:TWidget);cdecl;
  TXtWorkProc = function (para1:TXtPointer):TBoolean;cdecl;

  TSubstitutionRec = record
      match : char;
      substitution : TXtString;
    end;
  PSubstitutionRec = ^TSubstitutionRec;
  TSubstitution = PSubstitutionRec;
  PSubstitution = ^TSubstitution;

  TXtFilePredicate = function (para1:TString):TBoolean;cdecl;

  PXtRequestId = ^TXtRequestId;
  TXtRequestId = TXtPointer;

    TXtCheckpointTokenRec = record
        save_type : longint;
        interact_style : longint;
        shutdown : TBoolean;
        fast : TBoolean;
        cancel_shutdown : TBoolean;
        phase : longint;
        interact_dialog_type : longint;
        request_cancel : TBoolean;
        request_next_phase : TBoolean;
        save_success : TBoolean;
        _type : longint;
        widget : TWidget;
      end;
    PXtCheckpointTokenRec = ^TXtCheckpointTokenRec;
    TXtCheckpointToken = PXtCheckpointTokenRec;
    PXtCheckpointToken = ^TXtCheckpointToken;

  TXtCreateHookDataRec = record
      _type : TString;
      widget : TWidget;
      args : TArgList;
      num_args : TCardinal;
    end;
  PXtCreateHookDataRec = ^TXtCreateHookDataRec;
  TXtCreateHookData = PXtCreateHookDataRec;
  PXtCreateHookData = ^TXtCreateHookData;

  TXtChangeHookDataRec = record
      _type : TString;
      widget : TWidget;
      event_data : TXtPointer;
      num_event_data : TCardinal;
    end;
  PXtChangeHookDataRec = ^TXtChangeHookDataRec;
  TXtChangeHookData = PXtChangeHookDataRec;
  PXtChangeHookData = ^TXtChangeHookData;

  TXtChangeHookSetValuesDataRec = record
      old : TWidget;
      req : TWidget;
      args : TArgList;
      num_args : TCardinal;
    end;
  PXtChangeHookSetValuesDataRec = ^TXtChangeHookSetValuesDataRec;
  TXtChangeHookSetValuesData = PXtChangeHookSetValuesDataRec;
  PXtChangeHookSetValuesData = ^TXtChangeHookSetValuesData;

  TXtConfigureHookDataRec = record
      _type : TString;
      widget : TWidget;
      changeMask : TXtGeometryMask;
      changes : TXWindowChanges;
    end;
  PXtConfigureHookDataRec = ^TXtConfigureHookDataRec;
  TXtConfigureHookData = PXtConfigureHookDataRec;
  PXtConfigureHookData = ^TXtConfigureHookData;

  TXtGeometryHookDataRec = record
      _type : TString;
      widget : TWidget;
      request : PXtWidgetGeometry;
      reply : PXtWidgetGeometry;
      result : TXtGeometryResult;
    end;
  PXtGeometryHookDataRec = ^TXtGeometryHookDataRec;
  TXtGeometryHookData = PXtGeometryHookDataRec;
  PXtGeometryHookData = ^TXtGeometryHookData;

  TXtDestroyHookDataRec = record
      _type : TString;
      widget : TWidget;
    end;
  PXtDestroyHookDataRec = ^TXtDestroyHookDataRec;
  TXtDestroyHookData = PXtDestroyHookDataRec;
  PXtDestroyHookData = ^TXtDestroyHookData;

  TXtConvertSelectionProc = function (para1:TWidget; para2:PAtom; para3:PAtom; para4:PAtom; para5:PXtPointer;
               para6:Pdword; para7:Plongint):TBoolean;cdecl;
  TXtLoseSelectionProc = procedure (para1:TWidget; para2:PAtom);cdecl;
  TXtSelectionDoneProc = procedure (para1:TWidget; para2:PAtom; para3:PAtom);cdecl;
  TXtSelectionCallbackProc = procedure (para1:TWidget; para2:TXtPointer; para3:PAtom; para4:PAtom; para5:TXtPointer;
                para6:Pdword; para7:Plongint);cdecl;
  TXtLoseSelectionIncrProc = procedure (para1:TWidget; para2:PAtom; para3:TXtPointer);cdecl;
  TXtSelectionDoneIncrProc = procedure (para1:TWidget; para2:PAtom; para3:PAtom; para4:PXtRequestId; para5:TXtPointer);cdecl;
  TXtConvertSelectionIncrProc = function (para1:TWidget; para2:PAtom; para3:PAtom; para4:PAtom; para5:PXtPointer;
               para6:Pdword; para7:Plongint; para8:Pdword; para9:TXtPointer; para10:PXtRequestId):TBoolean;cdecl;
  TXtCancelConvertSelectionProc = procedure (para1:TWidget; para2:PAtom; para3:PAtom; para4:PXtRequestId; para5:TXtPointer);cdecl;
  TXtEventDispatchProc = function (para1:PXEvent):TBoolean;cdecl;
  TXtExtensionSelectProc = procedure (para1:TWidget; para2:Plongint; para3:PXtPointer; para4:longint; para5:TXtPointer);cdecl;

function XtConvertAndStore(para1:TWidget; para2:TXtString; para3:PXrmValue; para4:TXtString; para5:PXrmValue):TBoolean;cdecl;external libXT;
function XtCallConverter(para1:PDisplay; para2:TXtTypeConverter; para3:TXrmValuePtr; para4:TCardinal; para5:TXrmValuePtr;
           para6:PXrmValue; para7:PXtCacheRef):TBoolean;cdecl;external libXT;
function XtDispatchEvent(para1:PXEvent):TBoolean;cdecl;external libXT;
function XtCallAcceptFocus(para1:TWidget; para2:PTime):TBoolean;cdecl;external libXT;
function XtPeekEvent(para1:PXEvent):TBoolean;cdecl;external libXT;
function XtAppPeekEvent(para1:TXtAppContext; para2:PXEvent):TBoolean;cdecl;external libXT;
function XtIsSubclass(para1:TWidget; para2:TWidgetClass):TBoolean;cdecl;external libXT;
function XtIsObject(para1:TWidget):TBoolean;cdecl;external libXT;
function _XtCheckSubclassFlag(para1:TWidget; para2:TXtXtEnum):TBoolean;cdecl;external libXT;
function _XtIsSubclassOf(para1:TWidget; para2:TWidgetClass; para3:TWidgetClass; para4:TXtXtEnum):TBoolean;cdecl;external libXT;
function XtIsManaged(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsRealized(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsSensitive(para1:TWidget):TBoolean;cdecl;external libXT;
function XtOwnSelection(para1:TWidget; para2:TAtom; para3:TTime; para4:TXtConvertSelectionProc; para5:TXtLoseSelectionProc;
           para6:TXtSelectionDoneProc):TBoolean;cdecl;external libXT;
function XtOwnSelectionIncremental(para1:TWidget; para2:TAtom; para3:TTime; para4:TXtConvertSelectionIncrProc; para5:TXtLoseSelectionIncrProc;
           para6:TXtSelectionDoneIncrProc; para7:TXtCancelConvertSelectionProc; para8:TXtPointer):TBoolean;cdecl;external libXT;
function XtMakeResizeRequest(para1:TWidget; para2:TXtDimension; para3:TXtDimension; para4:PDimension; para5:PDimension):TXtGeometryResult;cdecl;external libXT;
procedure XtTranslateCoords(para1:TWidget; para2:TXtPosition; para3:TXtPosition; para4:PPosition; para5:PPosition);cdecl;external libXT;
function XtGetKeysymTable(para1:PDisplay; para2:PKeyCode; para3:Plongint):PKeySym;cdecl;external libXT;
procedure XtKeysymToKeycodeList(para1:PDisplay; para2:TKeySym; para3:PPKeyCode; para4:PCardinal);cdecl;external libXT;
procedure XtStringConversionWarning(para1:TXtString; para2:TXtString);cdecl;external libXT;
procedure XtDisplayStringConversionWarning(para1:PDisplay; para2:TXtString; para3:TXtString);cdecl;external libXT;
  var
    colorConvertArgs : PXtConvertArgRec;cvar;external libXT;
    screenConvertArg : PXtConvertArgRec;cvar;external libXT;

procedure XtAppAddConverter(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtConverter; para5:TXtConvertArgList; 
            para6:TCardinal);cdecl;external libXT;
procedure XtAddConverter(para1:TXtString; para2:TXtString; para3:TXtConverter; para4:TXtConvertArgList; para5:TCardinal);cdecl;external libXT;
procedure XtSetTypeConverter(para1:TXtString; para2:TXtString; para3:TXtTypeConverter; para4:TXtConvertArgList; para5:TCardinal;
            para6:TXtCacheType; para7:TXtDestructor);cdecl;external libXT;
procedure XtAppSetTypeConverter(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtTypeConverter; para5:TXtConvertArgList;
            para6:TCardinal; para7:TXtCacheType; para8:TXtDestructor);cdecl;external libXT;
procedure XtConvert(para1:TWidget; para2:TXtString; para3:PXrmValue; para4:TXtString; para5:PXrmValue);cdecl;external libXT;
procedure XtDirectConvert(para1:TXtConverter; para2:TXrmValuePtr; para3:TCardinal; para4:TXrmValuePtr; para5:PXrmValue);cdecl;external libXT;
function XtParseTranslationTable(para1:TXtString):TXtTranslations;cdecl;external libXT;
function XtParseAcceleratorTable(para1:TXtString):TXtAccelerators;cdecl;external libXT;
procedure XtOverrideTranslations(para1:TWidget; para2:TXtTranslations);cdecl;external libXT;
procedure XtAugmentTranslations(para1:TWidget; para2:TXtTranslations);cdecl;external libXT;
procedure XtInstallAccelerators(para1:TWidget; para2:TWidget);cdecl;external libXT;
procedure XtInstallAllAccelerators(para1:TWidget; para2:TWidget);cdecl;external libXT;
procedure XtUninstallTranslations(para1:TWidget);cdecl;external libXT;
procedure XtAppAddActions(para1:TXtAppContext; para2:TXtActionList; para3:TCardinal);cdecl;external libXT;
procedure XtAddActions(para1:TXtActionList; para2:TCardinal);cdecl;external libXT;
function XtAppAddActionHook(para1:TXtAppContext; para2:TXtActionHookProc; para3:TXtPointer):TXtActionHookId;cdecl;external libXT;
procedure XtRemoveActionHook(para1:TXtActionHookId);cdecl;external libXT;
procedure XtGetActionList(para1:TWidgetClass; para2:PXtActionList; para3:PCardinal);cdecl;external libXT;
procedure XtCallActionProc(para1:TWidget; para2:TXtString; para3:PXEvent; para4:PString; para5:TCardinal);cdecl;external libXT;
procedure XtRegisterGrabAction(para1:TXtActionProc; para2:TXtBoolean; para3:dword; para4:longint; para5:longint);cdecl;external libXT;
procedure XtSetMultiClickTime(para1:PDisplay; para2:longint);cdecl;external libXT;
function XtGetMultiClickTime(para1:PDisplay):longint;cdecl;external libXT;
function XtGetActionKeysym(para1:PXEvent; para2:PModifiers):TKeySym;cdecl;external libXT;
procedure XtTranslateKeycode(para1:PDisplay; para2:TXtKeyCode; para3:TModifiers; para4:PModifiers; para5:PKeySym);cdecl;external libXT;
procedure XtTranslateKey(para1:PDisplay; para2:TXtKeyCode; para3:TModifiers; para4:PModifiers; para5:PKeySym);cdecl;external libXT;
procedure XtSetKeyTranslator(para1:PDisplay; para2:TXtKeyProc);cdecl;external libXT;
procedure XtRegisterCaseConverter(para1:PDisplay; para2:TXtCaseProc; para3:TKeySym; para4:TKeySym);cdecl;external libXT;
procedure XtConvertCase(para1:PDisplay; para2:TKeySym; para3:PKeySym; para4:PKeySym);cdecl;external libXT;
function XtAllEvents : TEventMask;
procedure XtAddEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer);cdecl;external libXT;
procedure XtRemoveEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer);cdecl;external libXT;
procedure XtAddRawEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer);cdecl;external libXT;
procedure XtRemoveRawEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer);cdecl;external libXT;
procedure XtInsertEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer;
            para6:TXtListPosition);cdecl;external libXT;
procedure XtInsertRawEventHandler(para1:TWidget; para2:TEventMask; para3:TXtBoolean; para4:TXtEventHandler; para5:TXtPointer;
            para6:TXtListPosition);cdecl;external libXT;
function XtSetEventDispatcher(para1:PDisplay; para2:longint; para3:TXtEventDispatchProc):TXtEventDispatchProc;cdecl;external libXT;
function XtDispatchEventToWidget(para1:TWidget; para2:PXEvent):TBoolean;cdecl;external libXT;
procedure XtInsertEventTypeHandler(para1:TWidget; para2:longint; para3:TXtPointer; para4:TXtEventHandler; para5:TXtPointer;
            para6:TXtListPosition);cdecl;external libXT;
procedure XtRemoveEventTypeHandler(para1:TWidget; para2:longint; para3:TXtPointer; para4:TXtEventHandler; para5:TXtPointer);cdecl;external libXT;
function XtBuildEventMask(para1:TWidget):TEventMask;cdecl;external libXT;
procedure XtRegisterExtensionSelector(para1:PDisplay; para2:longint; para3:longint; para4:TXtExtensionSelectProc; para5:TXtPointer);cdecl;external libXT;
procedure XtAddGrab(para1:TWidget; para2:TXtBoolean; para3:TXtBoolean);cdecl;external libXT;
procedure XtRemoveGrab(para1:TWidget);cdecl;external libXT;
procedure XtProcessEvent(para1:TXtInputMask);cdecl;external libXT;
procedure XtAppProcessEvent(para1:TXtAppContext; para2:TXtInputMask);cdecl;external libXT;
procedure XtMainLoop;cdecl;external libXT;
procedure XtAppMainLoop(para1:TXtAppContext);cdecl;external libXT;
procedure XtAddExposureToRegion(para1:PXEvent; para2:TRegion);cdecl;external libXT;
procedure XtSetKeyboardFocus(para1:TWidget; para2:TWidget);cdecl;external libXT;
function XtGetKeyboardFocusWidget(para1:TWidget):TWidget;cdecl;external libXT;
function XtLastEventProcessed(para1:PDisplay):PXEvent;cdecl;external libXT;
function XtLastTimestampProcessed(para1:PDisplay):TTime;cdecl;external libXT;
function XtAddTimeOut(para1:dword; para2:TXtTimerCallbackProc; para3:TXtPointer):TXtIntervalId;cdecl;external libXT;
function XtAppAddTimeOut(para1:TXtAppContext; para2:dword; para3:TXtTimerCallbackProc; para4:TXtPointer):TXtIntervalId;cdecl;external libXT;
procedure XtRemoveTimeOut(para1:TXtIntervalId);cdecl;external libXT;
function XtAddInput(para1:longint; para2:TXtPointer; para3:TXtInputCallbackProc; para4:TXtPointer):TXtInputId;cdecl;external libXT;
function XtAppAddInput(para1:TXtAppContext; para2:longint; para3:TXtPointer; para4:TXtInputCallbackProc; para5:TXtPointer):TXtInputId;cdecl;external libXT;
procedure XtRemoveInput(para1:TXtInputId);cdecl;external libXT;
function XtAddSignal(para1:TXtSignalCallbackProc; para2:TXtPointer):TXtSignalId;cdecl;external libXT;
function XtAppAddSignal(para1:TXtAppContext; para2:TXtSignalCallbackProc; para3:TXtPointer):TXtSignalId;cdecl;external libXT;
procedure XtRemoveSignal(para1:TXtSignalId);cdecl;external libXT;
procedure XtNoticeSignal(para1:TXtSignalId);cdecl;external libXT;
procedure XtNextEvent(para1:PXEvent);cdecl;external libXT;
procedure XtAppNextEvent(para1:TXtAppContext; para2:PXEvent);cdecl;external libXT;
function XtPending:TBoolean;cdecl;external libXT;
function XtAppPending(para1:TXtAppContext):TXtInputMask;cdecl;external libXT;
function XtAppAddBlockHook(para1:TXtAppContext; para2:TXtBlockHookProc; para3:TXtPointer):TXtBlockHookId;cdecl;external libXT;
procedure XtRemoveBlockHook(para1:TXtBlockHookId);cdecl;external libXT;

function XtIsOverrideShell(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsVendorShell(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsTransientShell(para1:TWidget):TBoolean;cdecl;external libXT;

function XtIsApplicationShell(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsSessionShell(para1:TWidget):TBoolean;cdecl;external libXT;
procedure XtRealizeWidget(para1:TWidget);cdecl;external libXT;
procedure XtUnrealizeWidget(para1:TWidget);cdecl;external libXT;
procedure XtDestroyWidget(para1:TWidget);cdecl;external libXT;
procedure XtSetSensitive(para1:TWidget; para2:TXtBoolean);cdecl;external libXT;
procedure XtSetMappedWhenManaged(para1:TWidget; para2:TXtBoolean);cdecl;external libXT;
function XtNameToWidget(para1:TWidget; para2:TXtString):TWidget;cdecl;external libXT;
function XtWindowToWidget(para1:PDisplay; para2:TWindow):TWidget;cdecl;external libXT;
function XtGetClassExtension(para1:TWidgetClass; para2:TCardinal; para3:TXrmQuark; para4:longint; para5:TCardinal):TXtPointer;cdecl;external libXT;
function XtMergeArgLists(para1:TArgList; para2:TCardinal; para3:TArgList; para4:TCardinal):TArgList;cdecl;external libXT;
function XtVaCreateArgsList(para1:TXtPointer; args:array of const):TXtVarArgsList;cdecl;external libXT;
function XtVaCreateArgsList(para1:TXtPointer):TXtVarArgsList;cdecl;external libXT;
function XtDisplay(para1:TWidget):PDisplay;cdecl;external libXT;
function XtDisplayOfObject(para1:TWidget):PDisplay;cdecl;external libXT;
function XtScreen(para1:TWidget):PScreen;cdecl;external libXT;
function XtScreenOfObject(para1:TWidget):PScreen;cdecl;external libXT;
function XtWindow(para1:TWidget):TWindow;cdecl;external libXT;
function XtWindowOfObject(para1:TWidget):TWindow;cdecl;external libXT;
function XtName(para1:TWidget):TString;cdecl;external libXT;
function XtSuperclass(para1:TWidget):TWidgetClass;cdecl;external libXT;
function XtClass(para1:TWidget):TWidgetClass;cdecl;external libXT;
function XtParent(para1:TWidget):TWidget;cdecl;external libXT;
procedure XtMapWidget(para1:TWidget);cdecl;external libXT;
procedure XtUnmapWidget(para1:TWidget);cdecl;external libXT;
procedure XtAddCallback(para1:TWidget; para2:TXtString; para3:TXtCallbackProc; para4:TXtPointer);cdecl;external libXT;
procedure XtRemoveCallback(para1:TWidget; para2:TXtString; para3:TXtCallbackProc; para4:TXtPointer);cdecl;external libXT;
procedure XtAddCallbacks(para1:TWidget; para2:TXtString; para3:TXtCallbackList);cdecl;external libXT;
procedure XtRemoveCallbacks(para1:TWidget; para2:TXtString; para3:TXtCallbackList);cdecl;external libXT;
procedure XtRemoveAllCallbacks(para1:TWidget; para2:TXtString);cdecl;external libXT;
procedure XtCallCallbacks(para1:TWidget; para2:TXtString; para3:TXtPointer);cdecl;external libXT;
procedure XtCallCallbackList(para1:TWidget; para2:TXtCallbackList; para3:TXtPointer);cdecl;external libXT;
function XtHasCallbacks(para1:TWidget; para2:TXtString):TXtCallbackStatus;cdecl;external libXT;
function XtMakeGeometryRequest(para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry):TXtGeometryResult;cdecl;external libXT;
function XtQueryGeometry(para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry):TXtGeometryResult;cdecl;external libXT;
function XtCreatePopupShell(para1:TXtString; para2:TWidgetClass; para3:TWidget; para4:TArgList; para5:TCardinal):TWidget;cdecl;external libXT;
function XtVaCreatePopupShell(para1:TXtString; para2:TWidgetClass; para3:TWidget; args:array of const):TWidget;cdecl;external libXT;
function XtVaCreatePopupShell(para1:TXtString; para2:TWidgetClass; para3:TWidget):TWidget;cdecl;external libXT;
procedure XtPopup(para1:TWidget; para2:TXtGrabKind);cdecl;external libXT;
procedure XtPopupSpringLoaded(para1:TWidget);cdecl;external libXT;
procedure XtCallbackNone(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtCallbackNonexclusive(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtCallbackExclusive(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtPopdown(para1:TWidget);cdecl;external libXT;
procedure XtCallbackPopdown(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtMenuPopupAction(para1:TWidget; para2:PXEvent; para3:PString; para4:PCardinal);cdecl;external libXT;
function XtCreateWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget; para4:TArgList; para5:TCardinal):TWidget;cdecl;external libXT;
function XtCreateManagedWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget; para4:TArgList; para5:TCardinal):TWidget;cdecl;external libXT;
function XtVaCreateWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget; args:array of const):TWidget;cdecl;external libXT;
function XtVaCreateWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget):TWidget;cdecl;external libXT;
function XtVaCreateManagedWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget; args:array of const):TWidget;cdecl;external libXT;
function XtVaCreateManagedWidget(para1:TXtString; para2:TWidgetClass; para3:TWidget):TWidget;cdecl;external libXT;
function XtCreateApplicationShell(para1:TXtString; para2:TWidgetClass; para3:TArgList; para4:TCardinal):TWidget;cdecl;external libXT;
function XtAppCreateShell(para1:TXtString; para2:TXtString; para3:TWidgetClass; para4:PDisplay; para5:TArgList;
           para6:TCardinal):TWidget;cdecl;external libXT;
function XtVaAppCreateShell(para1:TXtString; para2:TXtString; para3:TWidgetClass; para4:PDisplay; args:array of const):TWidget;cdecl;external libXT;
function XtVaAppCreateShell(para1:TXtString; para2:TXtString; para3:TWidgetClass; para4:PDisplay):TWidget;cdecl;external libXT;
procedure XtToolkitInitialize;cdecl;external libXT;
function XtSetLanguageProc(para1:TXtAppContext; para2:TXtLanguageProc; para3:TXtPointer):TXtLanguageProc;cdecl;external libXT;
procedure XtDisplayInitialize(para1:TXtAppContext; para2:PDisplay; para3:TXtString; para4:TXtString; para5:PXrmOptionDescRec;
            para6:TCardinal; para7:Plongint; para8:PXtString);cdecl;external libXT;
function XtOpenApplication(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint;
           para6:PXtString; para7:PString; para8:TWidgetClass; para9:TArgList; para10:TCardinal):TWidget;cdecl;external libXT;
function XtVaOpenApplication(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint;
           para6:PXtString; para7:PString; para8:TWidgetClass; args:array of const):TWidget;cdecl;external libXT;
function XtVaOpenApplication(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint; 
           para6:PXtString; para7:PString; para8:TWidgetClass):TWidget;cdecl;external libXT;
function XtAppInitialize(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint;
           para6:PXtString; para7:PString; para8:TArgList; para9:TCardinal):TWidget;cdecl;external libXT;
function XtVaAppInitialize(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint;
           para6:PXtString; para7:PString; args:array of const):TWidget;cdecl;external libXT;
function XtVaAppInitialize(para1:PXtAppContext; para2:TXtString; para3:TXrmOptionDescList; para4:TCardinal; para5:Plongint; 
           para6:PXtString; para7:PString):TWidget;cdecl;external libXT;
function XtInitialize(para1:TXtString; para2:TXtString; para3:PXrmOptionDescRec; para4:TCardinal; para5:Plongint;
           para6:PXtString):TWidget;cdecl;external libXT;
function XtOpenDisplay(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtString; para5:PXrmOptionDescRec;
           para6:TCardinal; para7:Plongint; para8:PXtString):PDisplay;cdecl;external libXT;
function XtCreateApplicationContext:TXtAppContext;cdecl;external libXT;
procedure XtAppSetFallbackResources(para1:TXtAppContext; para2:PString);cdecl;external libXT;
procedure XtDestroyApplicationContext(para1:TXtAppContext);cdecl;external libXT;
procedure XtInitializeWidgetClass(para1:TWidgetClass);cdecl;external libXT;
function XtWidgetToApplicationContext(para1:TWidget):TXtAppContext;cdecl;external libXT;
function XtDisplayToApplicationContext(para1:PDisplay):TXtAppContext;cdecl;external libXT;
function XtDatabase(para1:PDisplay):TXrmDatabase;cdecl;external libXT;
function XtScreenDatabase(para1:PScreen):TXrmDatabase;cdecl;external libXT;
procedure XtCloseDisplay(para1:PDisplay);cdecl;external libXT;
procedure XtGetApplicationResources(para1:TWidget; para2:TXtPointer; para3:TXtResourceList; para4:TCardinal; para5:TArgList;
            para6:TCardinal);cdecl;external libXT;
procedure XtVaGetApplicationResources(para1:TWidget; para2:TXtPointer; para3:TXtResourceList; para4:TCardinal; args:array of const);cdecl;external libXT;
procedure XtVaGetApplicationResources(para1:TWidget; para2:TXtPointer; para3:TXtResourceList; para4:TCardinal);cdecl;external libXT;
procedure XtGetSubresources(para1:TWidget; para2:TXtPointer; para3:TXtString; para4:TXtString; para5:TXtResourceList;
            para6:TCardinal; para7:TArgList; para8:TCardinal);cdecl;external libXT;
procedure XtVaGetSubresources(para1:TWidget; para2:TXtPointer; para3:TXtString; para4:TXtString; para5:TXtResourceList;
            para6:TCardinal; args:array of const);cdecl;external libXT;
procedure XtVaGetSubresources(para1:TWidget; para2:TXtPointer; para3:TXtString; para4:TXtString; para5:TXtResourceList; 
            para6:TCardinal);cdecl;external libXT;
procedure XtSetValues(para1:TWidget; para2:TArgList; para3:TCardinal);cdecl;external libXT;
procedure XtVaSetValues(para1:TWidget; args:array of const);cdecl;external libXT;
procedure XtVaSetValues(para1:TWidget);cdecl;external libXT;
procedure XtGetValues(para1:TWidget; para2:TArgList; para3:TCardinal);cdecl;external libXT;
procedure XtVaGetValues(para1:TWidget; args:array of const);cdecl;external libXT;
procedure XtVaGetValues(para1:TWidget);cdecl;external libXT;
procedure XtSetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal; para4:TArgList; para5:TCardinal);cdecl;external libXT;
procedure XtVaSetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal; args:array of const);cdecl;external libXT;
procedure XtVaSetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal);cdecl;external libXT;
procedure XtGetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal; para4:TArgList; para5:TCardinal);cdecl;external libXT;
procedure XtVaGetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal; args:array of const);cdecl;external libXT;
procedure XtVaGetSubvalues(para1:TXtPointer; para2:TXtResourceList; para3:TCardinal);cdecl;external libXT;
procedure XtGetResourceList(para1:TWidgetClass; para2:PXtResourceList; para3:PCardinal);cdecl;external libXT;
procedure XtGetConstraintResourceList(para1:TWidgetClass; para2:PXtResourceList; para3:PCardinal);cdecl;external libXT;
function XtUnspecifiedPixmap : TPixmap;

function XtSessionGetToken(para1:TWidget):TXtCheckpointToken;cdecl;external libXT;
procedure XtSessionReturnToken(para1:TXtCheckpointToken);cdecl;external libXT;
function XtAppSetErrorMsgHandler(para1:TXtAppContext; para2:TXtErrorMsgHandler):TXtErrorMsgHandler;cdecl;external libXT;
procedure XtSetErrorMsgHandler(para1:TXtErrorMsgHandler);cdecl;external libXT;
function XtAppSetWarningMsgHandler(para1:TXtAppContext; para2:TXtErrorMsgHandler):TXtErrorMsgHandler;cdecl;external libXT;
procedure XtSetWarningMsgHandler(para1:TXtErrorMsgHandler);cdecl;external libXT;
procedure XtAppErrorMsg(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtString; para5:TXtString;
            para6:PString; para7:PCardinal);cdecl;external libXT;
procedure XtErrorMsg(para1:TXtString; para2:TXtString; para3:TXtString; para4:TXtString; para5:PString;
            para6:PCardinal);cdecl;external libXT;
procedure XtAppWarningMsg(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtString; para5:TXtString;
            para6:PString; para7:PCardinal);cdecl;external libXT;
procedure XtWarningMsg(para1:TXtString; para2:TXtString; para3:TXtString; para4:TXtString; para5:PString;
            para6:PCardinal);cdecl;external libXT;
function XtAppSetErrorHandler(para1:TXtAppContext; para2:TXtErrorHandler):TXtErrorHandler;cdecl;external libXT;
procedure XtSetErrorHandler(para1:TXtErrorHandler);cdecl;external libXT;
function XtAppSetWarningHandler(para1:TXtAppContext; para2:TXtErrorHandler):TXtErrorHandler;cdecl;external libXT;
procedure XtSetWarningHandler(para1:TXtErrorHandler);cdecl;external libXT;
procedure XtAppError(para1:TXtAppContext; para2:TXtString);cdecl;external libXT;
procedure XtError(para1:TXtString);cdecl;external libXT;
procedure XtAppWarning(para1:TXtAppContext; para2:TXtString);cdecl;external libXT;
procedure XtWarning(para1:TXtString);cdecl;external libXT;
function XtAppGetErrorDatabase(para1:TXtAppContext):PXrmDatabase;cdecl;external libXT;
function XtGetErrorDatabase:PXrmDatabase;cdecl;external libXT;
procedure XtAppGetErrorDatabaseText(para1:TXtAppContext; para2:TXtString; para3:TXtString; para4:TXtString; para5:TXtString;
            para6:TXtString; para7:longint; para8:TXrmDatabase);cdecl;external libXT;
procedure XtGetErrorDatabaseText(para1:TXtString; para2:TXtString; para3:TXtString; para4:TXtString; para5:TXtString;
            para6:longint);cdecl;external libXT;
function XtMalloc(para1:TCardinal):Pchar;cdecl;external libXT;
function XtCalloc(para1:TCardinal; para2:TCardinal):Pchar;cdecl;external libXT;
function XtRealloc(para1:Pchar; para2:TCardinal):Pchar;cdecl;external libXT;
procedure XtFree(para1:Pchar);cdecl;external libXT;
function XtAsprintf(new_string:PXtString; format:Pchar; args:array of const):TCardinal;cdecl;external libXT;
function XtAsprintf(new_string:PXtString; format:Pchar):TCardinal;cdecl;external libXT;

function _XtMalloc(para1:TCardinal; para2:Pchar; para3:longint):Pchar;cdecl;external libXT;
function _XtRealloc(para1:Pchar; para2:TCardinal; para3:Pchar; para4:longint):Pchar;cdecl;external libXT;
function _XtCalloc(para1:TCardinal; para2:TCardinal; para3:Pchar; para4:longint):Pchar;cdecl;external libXT;
procedure _XtFree(para1:Pchar);cdecl;external libXT;
function _XtIsValidPointer(para1:Pchar):TBoolean;cdecl;external libXT;
procedure _XtPrintMemory(para1:Pchar);cdecl;external libXT;

function XtNewString(para1:TString):TString;cdecl;external libXT;
function XtAddWorkProc(para1:TXtWorkProc; para2:TXtPointer):TXtWorkProcId;cdecl;external libXT;
function XtAppAddWorkProc(para1:TXtAppContext; para2:TXtWorkProc; para3:TXtPointer):TXtWorkProcId;cdecl;external libXT;
procedure XtRemoveWorkProc(para1:TXtWorkProcId);cdecl;external libXT;
function XtGetGC(para1:TWidget; para2:TXtGCMask; para3:PXGCValues):TGC;cdecl;external libXT;
function XtAllocateGC(para1:TWidget; para2:TCardinal; para3:TXtGCMask; para4:PXGCValues; para5:TXtGCMask;
           para6:TXtGCMask):TGC;cdecl;external libXT;
procedure XtDestroyGC(para1:TGC);cdecl;external libXT;
procedure XtReleaseGC(para1:TWidget; para2:TGC);cdecl;external libXT;
procedure XtAppReleaseCacheRefs(para1:TXtAppContext; para2:PXtCacheRef);cdecl;external libXT;
procedure XtCallbackReleaseCacheRef(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtCallbackReleaseCacheRefList(para1:TWidget; para2:TXtPointer; para3:TXtPointer);cdecl;external libXT;
procedure XtSetWMColormapWindows(para1:TWidget; para2:PWidget; para3:TCardinal);cdecl;external libXT;
function XtFindFile(para1:TXtString; para2:TSubstitution; para3:TCardinal; para4:TXtFilePredicate):TXtString;cdecl;external libXT;
function XtResolvePathname(para1:PDisplay; para2:TXtString; para3:TXtString; para4:TXtString; para5:TXtString;
           para6:TSubstitution; para7:TCardinal; para8:TXtFilePredicate):TXtString;cdecl;external libXT;

procedure XtDisownSelection(para1:TWidget; para2:TAtom; para3:TTime);cdecl;external libXT;
procedure XtGetSelectionValue(para1:TWidget; para2:TAtom; para3:TAtom; para4:TXtSelectionCallbackProc; para5:TXtPointer;
            para6:TTime);cdecl;external libXT;
procedure XtGetSelectionValues(para1:TWidget; para2:TAtom; para3:PAtom; para4:longint; para5:TXtSelectionCallbackProc;
            para6:PXtPointer; para7:TTime);cdecl;external libXT;
procedure XtAppSetSelectionTimeout(para1:TXtAppContext; para2:dword);cdecl;external libXT;
procedure XtSetSelectionTimeout(para1:dword);cdecl;external libXT;
function XtAppGetSelectionTimeout(para1:TXtAppContext):dword;cdecl;external libXT;
function XtGetSelectionTimeout:dword;cdecl;external libXT;
function XtGetSelectionRequest(para1:TWidget; para2:TAtom; para3:TXtRequestId):PXSelectionRequestEvent;cdecl;external libXT;
procedure XtGetSelectionValueIncremental(para1:TWidget; para2:TAtom; para3:TAtom; para4:TXtSelectionCallbackProc; para5:TXtPointer;
            para6:TTime);cdecl;external libXT;
procedure XtGetSelectionValuesIncremental(para1:TWidget; para2:TAtom; para3:PAtom; para4:longint; para5:TXtSelectionCallbackProc;
            para6:PXtPointer; para7:TTime);cdecl;external libXT;
procedure XtSetSelectionParameters(para1:TWidget; para2:TAtom; para3:TAtom; para4:TXtPointer; para5:dword;
            para6:longint);cdecl;external libXT;
procedure XtGetSelectionParameters(para1:TWidget; para2:TAtom; para3:TXtRequestId; para4:PAtom; para5:PXtPointer;
            para6:Pdword; para7:Plongint);cdecl;external libXT;
procedure XtCreateSelectionRequest(para1:TWidget; para2:TAtom);cdecl;external libXT;
procedure XtSendSelectionRequest(para1:TWidget; para2:TAtom; para3:TTime);cdecl;external libXT;
procedure XtCancelSelectionRequest(para1:TWidget; para2:TAtom);cdecl;external libXT;
function XtReservePropertyAtom(para1:TWidget):TAtom;cdecl;external libXT;
procedure XtReleasePropertyAtom(para1:TWidget; para2:TAtom);cdecl;external libXT;
procedure XtGrabKey(para1:TWidget; para2:TXtKeyCode; para3:TModifiers; para4:TXtBoolean; para5:longint;
            para6:longint);cdecl;external libXT;
procedure XtUngrabKey(para1:TWidget; para2:TXtKeyCode; para3:TModifiers);cdecl;external libXT;
function XtGrabKeyboard(para1:TWidget; para2:TXtBoolean; para3:longint; para4:longint; para5:TTime):longint;cdecl;external libXT;
procedure XtUngrabKeyboard(para1:TWidget; para2:TTime);cdecl;external libXT;
procedure XtGrabButton(para1:TWidget; para2:longint; para3:TModifiers; para4:TXtBoolean; para5:dword;
            para6:longint; para7:longint; para8:TWindow; para9:TCursor);cdecl;external libXT;
procedure XtUngrabButton(para1:TWidget; para2:dword; para3:TModifiers);cdecl;external libXT;
function XtGrabPointer(para1:TWidget; para2:TXtBoolean; para3:dword; para4:longint; para5:longint;
           para6:TWindow; para7:TCursor; para8:TTime):longint;cdecl;external libXT;
procedure XtUngrabPointer(para1:TWidget; para2:TTime);cdecl;external libXT;
procedure XtGetApplicationNameAndClass(para1:PDisplay; para2:PString; para3:PString);cdecl;external libXT;
procedure XtRegisterDrawable(para1:PDisplay; para2:TDrawable; para3:TWidget);cdecl;external libXT;
procedure XtUnregisterDrawable(para1:PDisplay; para2:TDrawable);cdecl;external libXT;
function XtHooksOfDisplay(para1:PDisplay):TWidget;cdecl;external libXT;
procedure XtGetDisplays(para1:TXtAppContext; para2:PPPDisplay; para3:PCardinal);cdecl;external libXT;
function XtToolkitThreadInitialize:TBoolean;cdecl;external libXT;
procedure XtAppSetExitFlag(para1:TXtAppContext);cdecl;external libXT;
function XtAppGetExitFlag(para1:TXtAppContext):TBoolean;cdecl;external libXT;
procedure XtAppLock(para1:TXtAppContext);cdecl;external libXT;
procedure XtAppUnlock(para1:TXtAppContext);cdecl;external libXT;
function XtCvtStringToAcceleratorTable(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToAtom(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToBool(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToBoolean(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToCommandArgArray(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToCursor(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToDimension(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToDirectoryString(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToDisplay(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToFile(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToFloat(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToFont(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToFontSet(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToFontStruct(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToGravity(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToInitialState(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToInt(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToPixel(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
//const
//  XtCvtStringToPosition = XtCvtStringToShort;  

function XtCvtStringToRestartStyle(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr; 
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToShort(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToTranslationTable(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToUnsignedChar(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtStringToVisual(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToBool(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToBoolean(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToColor(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
//const
//  XtCvtIntToDimension = XtCvtIntToShort;  

function XtCvtIntToFloat(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr; 
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToFont(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToPixel(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToPixmap(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
//const
//  XtCvtIntToPosition = XtCvtIntToShort;  

function XtCvtIntToShort(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr; 
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtIntToUnsignedChar(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
function XtCvtColorToPixel(para1:PDisplay; para2:TXrmValuePtr; para3:PCardinal; para4:TXrmValuePtr; para5:TXrmValuePtr;
           para6:PXtPointer):TBoolean;cdecl;external libXT;
//const
//  XtCvtPixelToColor = XtCvtIntToColor;

{ xxxxxxxxxxxxxxxxxxxxxxxxxxx }
{#define XtSetArg(arg, n, d) \ }
{    ((void)( (arg).name = (n), (arg).value = (XtArgVal)(d) )) }

{#define XtOffsetOf(s_type,field) XtOffset(s_type*,field) }

function XtUnspecifiedWindow : TWindow;
function XtUnspecifiedWindowGroup : TWindow;

function XtOffset(p_type,field : longint) : TCardinal;

  function XtMalloc(size : longint) : longint;
  function XtRealloc(ptr,size : longint) : longint;
  function XtCalloc(num,size : longint) : longint;
  function XtFree(ptr : longint) : longint;
  function XtNew(_type : longint) : Ptype;
  function XT_CONVERT_FAIL : TAtom;

function XtNumber(arr : longint) : TCardinal;

function XtIsRectObj(obj : longint) : longint;
function XtIsWidget(obj : longint) : longint;
function XtIsComposite(widget : longint) : longint;
function XtIsConstraint(widget : longint) : longint;
function XtIsShell(widget : longint) : longint;
function XtIsWMShell(widget : longint) : longint;
function XtIsTopLevelShell(widget : longint) : longint;



implementation

function XtNumber(arr : longint) : TCardinal;
begin
  XtNumber:=TCardinal((sizeof(arr))/(sizeof(arr[0])));
end;

function XtAllEvents : TEventMask;
  begin
    XtAllEvents:=TEventMask(-(1));
  end;

function XtIsRectObj(obj : longint) : longint;
begin
  XtIsRectObj:=_XtCheckSubclassFlag(object,TXtEnum($02));
end;

function XtIsWidget(obj : longint) : longint;
begin
  XtIsWidget:=_XtCheckSubclassFlag(object,TXtEnum($04));
end;

function XtIsComposite(widget : longint) : longint;
begin
  XtIsComposite:=_XtCheckSubclassFlag(widget,TXtEnum($08));
end;

function XtIsConstraint(widget : longint) : longint;
begin
  XtIsConstraint:=_XtCheckSubclassFlag(widget,TXtEnum($10));
end;

function XtIsShell(widget : longint) : longint;
begin
  XtIsShell:=_XtCheckSubclassFlag(widget,TXtEnum($20));
end;

function XtIsWMShell(widget : longint) : longint;
begin
  XtIsWMShell:=_XtCheckSubclassFlag(widget,TXtEnum($40));
end;

function XtIsTopLevelShell(widget : longint) : longint;
begin
  XtIsTopLevelShell:=_XtCheckSubclassFlag(widget,TXtEnum($80));
end;

function XtUnspecifiedPixmap : TPixmap;
  begin
    XtUnspecifiedPixmap:=TPixmap(2);
  end;

function XtUnspecifiedWindow : TWindow;
  begin
    XtUnspecifiedWindow:=TWindow(2);
  end;

function XtUnspecifiedWindowGroup : TWindow;
  begin
    XtUnspecifiedWindowGroup:=TWindow(3);
  end;

function XtOffset(p_type,field : longint) : TCardinal;
begin
  XtOffset:=TCardinal((Pchar(@((Tp_type(NULL))^.field)))-(Pchar(NULL)));
end;

function XtMalloc(size : longint) : longint;
begin
  XtMalloc:=_XtMalloc(size,__FILE__,__LINE__);
end;

function XtRealloc(ptr,size : longint) : longint;
begin
  XtRealloc:=_XtRealloc(ptr,size,__FILE__,__LINE__);
end;

function XtCalloc(num,size : longint) : longint;
begin
  XtCalloc:=_XtCalloc(num,size,__FILE__,__LINE__);
end;

function XtFree(ptr : longint) : longint;
begin
  XtFree:=_XtFree(ptr);
end;

function XtNew(_type : longint) : Ptype;
begin
  XtNew:=Ptype(XtMalloc(dword(sizeof(_type))));
end;

function XT_CONVERT_FAIL : TAtom;
  begin
    XT_CONVERT_FAIL:=TAtom($80000001);
  end;


end.
