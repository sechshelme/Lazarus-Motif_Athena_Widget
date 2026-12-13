
unit IntrinsicP;
interface

{
  Automatically converted by H2Pas 1.0.0 from IntrinsicP.h
  The following command line parameters were used:
    -p
    -T
    -d
    -c
    -e
    IntrinsicP.h
}

{ Pointers to basic pascal types, inserted by h2pas conversion program.}
Type
  PLongint  = ^Longint;
  PSmallInt = ^SmallInt;
  PByte     = ^Byte;
  PWord     = ^Word;
  PDWord    = ^DWord;
  PDouble   = ^Double;

Type
PBoolean  = ^Boolean;
PCardinal  = ^Cardinal;
PTime  = ^Time;
PVisual  = ^Visual;
PWidget  = ^Widget;
PXEvent  = ^XEvent;
PXrmResource  = ^XrmResource;
PXrmResourceList  = ^XrmResourceList;
PXSetWindowAttributes  = ^XSetWindowAttributes;
PXtPointer  = ^XtPointer;
PXtStateRec  = ^XtStateRec;
PXtTM  = ^XtTM;
PXtTMRec  = ^XtTMRec;
PXtTypedArg  = ^XtTypedArg;
PXtTypedArgList  = ^XtTypedArgList;
PXtValueMask  = ^XtValueMask;
PXtVersionType  = ^XtVersionType;
PXtWidgetGeometry  = ^XtWidgetGeometry;
{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}


{**********************************************************

Copyright 1987, 1988, 1994, 1998  The Open Group

Permission to use, copy, modify, distribute, and sell this software and its
documentation for any purpose is hereby granted without fee, provided that
the above copyright notice appear in all copies and that both that
copyright notice and this permission notice appear in supporting
documentation.

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL THE
OPEN GROUP BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN
AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

Except as contained in this notice, the name of The Open Group shall not be
used in advertising or otherwise to promote the sale, use or other dealings
in this Software without prior written authorization from The Open Group.


Copyright 1987, 1988 by Digital Equipment Corporation, Maynard, Massachusetts.

                        All Rights Reserved

Permission to use, copy, modify, and distribute this software and its
documentation for any purpose and without fee is hereby granted,
provided that the above copyright notice appear in all copies and that
both that copyright notice and this permission notice appear in
supporting documentation, and that the name of Digital not be
used in advertising or publicity pertaining to distribution of the
software without specific, written prior permission.

DIGITAL DISCLAIMS ALL WARRANTIES WITH REGARD TO THIS SOFTWARE, INCLUDING
ALL IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS, IN NO EVENT SHALL
DIGITAL BE LIABLE FOR ANY SPECIAL, INDIRECT OR CONSEQUENTIAL DAMAGES OR
ANY DAMAGES WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS,
WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION,
ARISING OUT OF OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS
SOFTWARE.

***************************************************************** }
{$ifndef _XtintrinsicP_h}
{$define _XtintrinsicP_h}
{$include <X11/Intrinsic.h>}
{
 * Field sizes and offsets of XrmResource must match those of XtResource.
 * Type long is used instead of XrmQuark here because XrmQuark and String
 * are not the same size on all systems.
  }
{ Resource name quark		 }
{ Resource class quark		 }
{ Resource representation type quark  }
{ Size in bytes of representation	 }
{ -offset-1				 }
{ Default representation type quark	 }
{ Default resource address		 }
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

const
  XT_VERSION = 11;  
  XT_REVISION = 6;  
  XtVersion = (11*1000)+6;  
  XtVersionDontCheck = 0;  
type

  TXtProc = procedure (para1:pointer);cdecl;
{ class  }

  TXtWidgetClassProc = procedure (para1:TWidgetClass);cdecl;
{ widget  }

  TXtWidgetProc = procedure (para1:TWidget);cdecl;
{ widget  }{ time  }

  TXtAcceptFocusProc = function (para1:TWidget; para2:PTime):TBoolean;cdecl;
{ widget  }{ args  }{ num_args  }

  TXtArgsProc = procedure (para1:TWidget; para2:TArgList; para3:PCardinal);cdecl;
{ request  }{ new  }{ args  }{ num_args  }

  TXtInitProc = procedure (para1:TWidget; para2:TWidget; para3:TArgList; para4:PCardinal);cdecl;
{ old  }{ request  }{ new  }{ args  }{ num_args  }

  TXtSetValuesFunc = function (para1:TWidget; para2:TWidget; para3:TWidget; para4:TArgList; para5:PCardinal):TBoolean;cdecl;
{ widget  }{ args  }{ num_args  }

  TXtArgsFunc = function (para1:TWidget; para2:TArgList; para3:PCardinal):TBoolean;cdecl;
{ old  }{ new  }{ request  }{ reply  }

  TXtAlmostProc = procedure (para1:TWidget; para2:TWidget; para3:PXtWidgetGeometry; para4:PXtWidgetGeometry);cdecl;
{ widget  }{ event  }{ region  }

  TXtExposeProc = procedure (para1:TWidget; para2:PXEvent; para3:TRegion);cdecl;
{ compress_exposure options }

{ was #define dname def_expr }
function XtExposeNoCompress : TXtEnum;  

{ was #define dname def_expr }
function XtExposeCompressSeries : TXtEnum;  

const
  XtExposeCompressMultiple = 2;  
  XtExposeCompressMaximal = 3;  
{ modifiers  }
  XtExposeGraphicsExpose = $10;  
  XtExposeGraphicsExposeMerged = $20;  
  XtExposeNoExpose = $40;  
  XtExposeNoRegion = $80;  
{ widget  }{ mask  }{ attributes  }
type

  TXtRealizeProc = procedure (para1:TWidget; para2:PXtValueMask; para3:PXSetWindowAttributes);cdecl;
{ widget  }{ request  }{ reply  }

  TXtGeometryHandler = function (para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry):TXtGeometryResult;cdecl;
{ widget  }{ str  }

  TXtStringProc = procedure (para1:TWidget; para2:TString);cdecl;
{ resource name  }
{ representation type name  }
{ representation  }
{ size of representation  }

  PXtTypedArg = ^TXtTypedArg;
  TXtTypedArg = record
      name : TString;
      _type : TString;
      value : TXtArgVal;
      size : longint;
    end;
  TXtTypedArgList = PXtTypedArg;
  PXtTypedArgList = ^TXtTypedArgList;
{ widget_class  }{ constraint_size  }{ more_bytes  }{ args  }{ num_args  }{ typed_args  }{ num_typed_args  }{ widget_return  }{ more_bytes_return  }

  TXtAllocateProc = procedure (para1:TWidgetClass; para2:PCardinal; para3:PCardinal; para4:TArgList; para5:PCardinal; 
                para6:TXtTypedArgList; para7:PCardinal; para8:PWidget; para9:PXtPointer);cdecl;
{ widget  }{ more_bytes  }

  TXtDeallocateProc = procedure (para1:TWidget; para2:TXtPointer);cdecl;
  PXtStateRec = ^TXtStateRec;
  TXtStateRec = record
      {undefined structure}
    end;

{ Forward declare before use for C++  }
{ private to Translation Manager     }
{ procedure bindings for actions     }
{ Translation Manager state ptr      }

  PXtTMRec = ^TXtTMRec;
  TXtTMRec = record
      translations : TXtTranslations;
      proc_table : TXtBoundActions;
      current_state : PXtStateRec;
      lastEventTime : dword;
    end;
  TXtTM = PXtTMRec;
  PXtTM = ^TXtTM;
{$include <X11/CoreP.h>}
{$include <X11/CompositeP.h>}
{$include <X11/ConstrainP.h>}
{$include <X11/ObjectP.h>}
{$include <X11/RectObjP.h>}
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   

function XtDisplay(widget : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtScreen(widget : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtWindow(widget : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtClass(widget : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSuperclass(widget : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsRealized(object : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtParent(widget : longint) : longint;

function XtIsRectObj(para1:TWidget):TBoolean;cdecl;external;
function XtIsWidget(para1:TWidget):TBoolean;cdecl;external;
function XtIsComposite(para1:TWidget):TBoolean;cdecl;external;
function XtIsConstraint(para1:TWidget):TBoolean;cdecl;external;
function XtIsShell(para1:TWidget):TBoolean;cdecl;external;
function XtIsWMShell(para1:TWidget):TBoolean;cdecl;external;
function XtIsTopLevelShell(para1:TWidget):TBoolean;cdecl;external;
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtCheckSubclass(w,widget_class,message : longint) : longint;

{ internal; implementation-dependent  }
{ object  }
function _XtWindowedAncestor(para1:TWidget):TWidget;cdecl;external;
procedure _XtInherit;cdecl;external;
{ widget  }{ client_data  }{ event  }{ cont  }procedure _XtHandleFocus(para1:TWidget; para2:TXtPointer; para3:PXEvent; para4:PBoolean);cdecl;external;
{ widget  }{ window_class  }{ visual  }{ value_mask  }{ attributes  }
procedure XtCreateWindow(para1:TWidget; para2:dword; para3:PVisual; para4:TXtValueMask; para5:PXSetWindowAttributes);cdecl;external;
{ widget  }{ width  }{ height  }{ border_width  }
procedure XtResizeWidget(para1:TWidget; para2:TXtDimension; para3:TXtDimension; para4:TXtDimension);cdecl;external;
{ widget  }{ x  }{ y  }
procedure XtMoveWidget(para1:TWidget; para2:TXtPosition; para3:TXtPosition);cdecl;external;
{ widget  }{ x  }{ y  }{ width  }{ height  }{ border_width  }
procedure XtConfigureWidget(para1:TWidget; para2:TXtPosition; para3:TXtPosition; para4:TXtDimension; para5:TXtDimension; 
            para6:TXtDimension);cdecl;external;
{ widget  }
procedure XtResizeWindow(para1:TWidget);cdecl;external;
procedure XtProcessLock;cdecl;external;
procedure XtProcessUnlock;cdecl;external;
{$endif}
{ _XtIntrinsicP_h  }
{ DON'T ADD STUFF AFTER THIS #endif  }

implementation

{ was #define dname def_expr }
function XtExposeNoCompress : TXtEnum;
  begin
    XtExposeNoCompress:=TXtEnum(_False);
  end;

{ was #define dname def_expr }
function XtExposeCompressSeries : TXtEnum;
  begin
    XtExposeCompressSeries:=TXtEnum(_True);
  end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtDisplay(widget : longint) : longint;
begin
  XtDisplay:=DisplayOfScreen(widget^.(core.screen));
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtScreen(widget : longint) : longint;
begin
  XtScreen:=widget^.(core.screen);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtWindow(widget : longint) : longint;
begin
  XtWindow:=widget^.(core.window);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtClass(widget : longint) : longint;
begin
  XtClass:=widget^.(core.widget_class);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSuperclass(widget : longint) : longint;
begin
  XtSuperclass:=(XtClass(widget))^.(core_class.superclass);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsRealized(object : longint) : longint;
begin
  XtIsRealized:=(XtWindowOfObject(object))<>None;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtParent(widget : longint) : longint;
begin
  XtParent:=widget^.(core.parent);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtCheckSubclass(w,widget_class,message : longint) : longint;
begin
  XtCheckSubclass:=blublu(w,widget_class,message);
end;


end.
