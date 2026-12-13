unit IntrinsicP;

interface

uses
  ctypes, x, xlib;

{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}

type
  PXrmResource = ^TXrmResource;
  TXrmResource = record
      xrm_name : longint;
      xrm_class : longint;
      xrm_type : longint;
      xrm_size : TCardinal;
      xrm_offset : longint;
      xrm_default_type : longint;
      xrm_default_addr : TXtPointer;
    end;
  TXrmResourceList = PXrmResource;
  PXrmResourceList = ^TXrmResourceList;

  PXtVersionType = ^TXtVersionType;
  TXtVersionType = dword;

type
  TXtProc = procedure (para1:pointer);cdecl;
  TXtWidgetClassProc = procedure (para1:TWidgetClass);cdecl;
  TXtWidgetProc = procedure (para1:TWidget);cdecl;
  TXtAcceptFocusProc = function (para1:TWidget; para2:PTime):TBoolean;cdecl;
  TXtArgsProc = procedure (para1:TWidget; para2:TArgList; para3:PCardinal);cdecl;
  TXtInitProc = procedure (para1:TWidget; para2:TWidget; para3:TArgList; para4:PCardinal);cdecl;
  TXtSetValuesFunc = function (para1:TWidget; para2:TWidget; para3:TWidget; para4:TArgList; para5:PCardinal):TBoolean;cdecl;
  TXtArgsFunc = function (para1:TWidget; para2:TArgList; para3:PCardinal):TBoolean;cdecl;
  TXtAlmostProc = procedure (para1:TWidget; para2:TWidget; para3:PXtWidgetGeometry; para4:PXtWidgetGeometry);cdecl;
  TXtExposeProc = procedure (para1:TWidget; para2:PXEvent; para3:TRegion);cdecl;

type
  TXtRealizeProc = procedure (para1:TWidget; para2:PXtValueMask; para3:PXSetWindowAttributes);cdecl;
  TXtGeometryHandler = function (para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry):TXtGeometryResult;cdecl;
  TXtStringProc = procedure (para1:TWidget; para2:TString);cdecl;

  PXtTypedArg = ^TXtTypedArg;
  TXtTypedArg = record
      name : TString;
      _type : TString;
      value : TXtArgVal;
      size : longint;
    end;
  TXtTypedArgList = PXtTypedArg;
  PXtTypedArgList = ^TXtTypedArgList;
  TXtAllocateProc = procedure (para1:TWidgetClass; para2:PCardinal; para3:PCardinal; para4:TArgList; para5:PCardinal;
                para6:TXtTypedArgList; para7:PCardinal; para8:PWidget; para9:PXtPointer);cdecl;

  TXtDeallocateProc = procedure (para1:TWidget; para2:TXtPointer);cdecl;
  PXtStateRec = ^TXtStateRec;
  TXtStateRec = record
    end;

  PXtTMRec = ^TXtTMRec;
  TXtTMRec = record
      translations : TXtTranslations;
      proc_table : TXtBoundActions;
      current_state : PXtStateRec;
      lastEventTime : dword;
    end;
  TXtTM = PXtTMRec;
  PXtTM = ^TXtTM;
function XtIsRectObj(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsWidget(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsComposite(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsConstraint(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsShell(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsWMShell(para1:TWidget):TBoolean;cdecl;external libXT;
function XtIsTopLevelShell(para1:TWidget):TBoolean;cdecl;external libXT;
function _XtWindowedAncestor(para1:TWidget):TWidget;cdecl;external libXT;
procedure _XtInherit;cdecl;external libXT;
procedure _XtHandleFocus(para1:TWidget; para2:TXtPointer; para3:PXEvent; para4:PBoolean);cdecl;external libXT;
procedure XtCreateWindow(para1:TWidget; para2:dword; para3:PVisual; para4:TXtValueMask; para5:PXSetWindowAttributes);cdecl;external libXT;
procedure XtResizeWidget(para1:TWidget; para2:TXtDimension; para3:TXtDimension; para4:TXtDimension);cdecl;external libXT;
procedure XtMoveWidget(para1:TWidget; para2:TXtPosition; para3:TXtPosition);cdecl;external libXT;
procedure XtConfigureWidget(para1:TWidget; para2:TXtPosition; para3:TXtPosition; para4:TXtDimension; para5:TXtDimension;
            para6:TXtDimension);cdecl;external libXT;
procedure XtResizeWindow(para1:TWidget);cdecl;external libXT;
procedure XtProcessLock;cdecl;external libXT;
procedure XtProcessUnlock;cdecl;external libXT;

function XtDisplay(widget : longint) : longint;
function XtScreen(widget : longint) : longint;
function XtWindow(widget : longint) : longint;
function XtClass(widget : longint) : longint;
function XtSuperclass(widget : longint) : longint;
function XtIsRealized(obj : longint) : longint;
function XtParent(widget : longint) : longint;
function XtCheckSubclass(w,widget_class,message : longint) : longint;


function XtExposeNoCompress : TXtEnum;
function XtExposeCompressSeries : TXtEnum;



implementation

function XtExposeNoCompress : TXtEnum;
  begin
    XtExposeNoCompress:=TXtEnum(_False);
  end;

function XtExposeCompressSeries : TXtEnum;
  begin
    XtExposeCompressSeries:=TXtEnum(_True);
  end;

function XtDisplay(widget : longint) : longint;
begin
  XtDisplay:=DisplayOfScreen(widget^.(core.screen));
end;

function XtScreen(widget : longint) : longint;
begin
  XtScreen:=widget^.(core.screen);
end;

function XtWindow(widget : longint) : longint;
begin
  XtWindow:=widget^.(core.window);
end;

function XtClass(widget : longint) : longint;
begin
  XtClass:=widget^.(core.widget_class);
end;

function XtSuperclass(widget : longint) : longint;
begin
  XtSuperclass:=(XtClass(widget))^.(core_class.superclass);
end;

function XtIsRealized(obj : longint) : longint;
begin
  XtIsRealized:=(XtWindowOfObject(obj))<>None;
end;

function XtParent(widget : longint) : longint;
begin
  XtParent:=widget^.(core.parent);
end;

function XtCheckSubclass(w,widget_class,message : longint) : longint;
begin
  XtCheckSubclass:=blublu(w,widget_class,message);
end;


end.
