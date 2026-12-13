
unit IntrinsicI;
interface

{
  Automatically converted by H2Pas 1.0.0 from IntrinsicI.h
  The following command line parameters were used:
    -p
    -T
    -d
    -c
    -e
    IntrinsicI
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
Pchar  = ^char;
PDisplay  = ^Display;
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
{$ifndef _XtintrinsicI_h}
{$define _XtintrinsicI_h}
{$include "Xtos.h"}
{$include "IntrinsicP.h"}
{$ifdef WIN32}
{$define _WILLWINSOCK_}
{$endif}
{$include <X11/Xos.h>}
{$include "Object.h"}
{$include "RectObj.h"}
{$include "ObjectP.h"}
{$include "RectObjP.h"}
{$include "ConvertI.h"}
{$include "TranslateI.h"}

const
  RectObjClassFlag = $02;  
  WidgetClassFlag = $04;  
  CompositeClassFlag = $08;  
  ConstraintClassFlag = $10;  
  ShellClassFlag = $20;  
  WMShellClassFlag = $40;  
  TopLevelClassFlag = $80;  
{
 * The following macros, though very handy, are not suitable for
 * IntrinsicP.h as they violate the rule that arguments are to
 * be evaluated exactly once.
  }
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   

function XtDisplayOfObject(object : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtScreenOfObject(object : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtWindowOfObject(object : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsManaged(object : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsSensitive(object : longint) : longint;

{***************************************************************
 *
 * Bit utilities
 *
 *************************************************************** }
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSetBits(dst,src,len : longint) : longint;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSetBit(dst,src : longint) : longint;

{***************************************************************
 *
 * Byte utilities
 *
 *************************************************************** }
const
  _XBCOPYFUNC = _XtBcopy;  
{$include <X11/Xfuncs.h>}
(* Const before type ignored *)
{ was #define dname(params) para_def_expr }
{ argument types are unknown }

function XtMemmove(dst,src,size : longint) : pointer;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtBZero(dst,size : longint) : longint;

(* Const before type ignored *)
(* Const before type ignored *)
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtMemcmp(b1,b2,size : longint) : longint;

{***************************************************************
 *
 * Stack cache allocation/free
 *
 *************************************************************** }
{**************************************************************
 *
 * Filename defines
 *
 ************************************************************* }
{ used by XtResolvePathname  }
{$ifndef XFILESEARCHPATHDEFAULT}

const
  XFILESEARCHPATHDEFAULT = '/usr/lib/X11/%L/%T/%N%S:/usr/lib/X11/%l/%T/%N%S:/usr/lib/X11/%T/%N%S';  
{$endif}
{ the following two were both "X Toolkit " prior to R4  }
{$ifndef XTERROR_PREFIX}

const
  XTERROR_PREFIX = '';  
{$endif}
{$ifndef XTWARNING_PREFIX}

const
  XTWARNING_PREFIX = '';  
{$endif}
{$ifndef ERRORDB}

const
  ERRORDB = '/usr/lib/X11/XtErrorDB';  
{$endif}
  var
    XtCXtToolkitError : TString;cvar;external;
{ alloc_type  }

procedure _XtAllocError(para1:TString);cdecl;external;
{ resources  }{ num_resources  }
procedure _XtCompileResourceList(para1:TXtResourceList; para2:TCardinal);cdecl;external;
{ widget  }{ request  }{ reply_return  }{ clear_rect_obj  }
function _XtMakeGeometryRequest(para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry; para4:PBoolean):TXtGeometryResult;cdecl;external;
{ widget  }
function _XtIsHookObject(para1:TWidget):TBoolean;cdecl;external;
{ widget  }
procedure _XtAddShellToHookObj(para1:TWidget);cdecl;external;
{ GCManager.c  }
procedure _XtGClistFree(dpy:PDisplay; pd:TXtPerDisplay);cdecl;external;
{* GeoTattler stuff  }
procedure _XtGeoTab(para1:longint);cdecl;external;
(* Const before type ignored *)
procedure _XtGeoTrace(widget:TWidget; para2:Pchar; args:array of const);cdecl;external;
procedure _XtGeoTrace(widget:TWidget; para2:Pchar);cdecl;external;
{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function CALLGEOTAT(f : longint) : longint;

{$ifndef XTTRACEMEMORY}
{ size  }

function __XtMalloc(para1:dword):Pchar;cdecl;external;
{ num  }{ size  }
function __XtCalloc(para1:dword; para2:dword):Pchar;cdecl;external;
{$else}

const
  __XtMalloc = XtMalloc;  
  __XtCalloc = XtCalloc;  
{$endif}
{$endif}
{ _XtintrinsicI_h  }
{ DON'T ADD STUFF AFTER THIS #endif  }

implementation

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtDisplayOfObject(object : longint) : longint;
var
   if_local1, if_local2 : longint;
(* result types are not known *)
begin
  if XtIsWidget(object) then
    if_local1:=object^.(core.(screen^.display))
  else
    if_local1:=_XtIsHookObject(object);
  if if_local1 then
    if_local2:=(THookObject(object))^.(hooks.(screen^.display))
  else
    if_local2:=(_XtWindowedAncestor(object))^.(core.(screen^.display));
  XtDisplayOfObject:=if_local2;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtScreenOfObject(object : longint) : longint;
var
   if_local1, if_local2 : longint;
(* result types are not known *)
begin
  if XtIsWidget(object) then
    if_local1:=object^.(core.screen)
  else
    if_local1:=_XtIsHookObject(object);
  if if_local1 then
    if_local2:=(THookObject(object))^.(hooks.screen)
  else
    if_local2:=(_XtWindowedAncestor(object))^.(core.screen);
  XtScreenOfObject:=if_local2;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtWindowOfObject(object : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsWidget(object) then
    if_local1:=object
  else
    if_local1:=_XtWindowedAncestor(object);
  XtWindowOfObject:=(if_local1)^.(core.window);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsManaged(object : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsRectObj(object) then
    if_local1:=object^.(core.managed)
  else
    if_local1:=_False;
  XtIsManaged:=if_local1;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsSensitive(object : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsRectObj(object) then
    if_local1:=(object^.(core.sensitive)) and (@(object^.(core.ancestor_sensitive)))
  else
    if_local1:=_False;
  XtIsSensitive:=if_local1;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSetBits(dst,src,len : longint) : longint;
begin
  XtSetBits:=dst:=(((1 shl len)-1) and (dword(src)));
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtSetBit(dst,src : longint) : longint;
begin
  XtSetBit:=XtSetBits(dst,src,1);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
function XtMemmove(dst,src,size : longint) : pointer;
begin
  XtMemmove:=pointer(memcpy(pointer(dst),pointer(src),Tsize_t(size)));
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtBZero(dst,size : longint) : longint;
begin
  XtBZero:=memset(pointer(dst),0,Tsize_t(size));
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtMemcmp(b1,b2,size : longint) : longint;
begin
  XtMemcmp:=memcmp(pointer(b1),pointer(b2),Tsize_t(size));
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function CALLGEOTAT(f : longint) : longint;
begin
  CALLGEOTAT:=f;
end;


end.
