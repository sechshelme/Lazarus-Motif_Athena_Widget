unit IntrinsicI;

interface

uses
  ctypes, x, xlib, XT_Common;

{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}

const
  RectObjClassFlag = $02;  
  WidgetClassFlag = $04;  
  CompositeClassFlag = $08;  
  ConstraintClassFlag = $10;  
  ShellClassFlag = $20;  
  WMShellClassFlag = $40;  
  TopLevelClassFlag = $80;  
const
  XFILESEARCHPATHDEFAULT = '/usr/lib/X11/%L/%T/%N%S:/usr/lib/X11/%l/%T/%N%S:/usr/lib/X11/%T/%N%S';  

  XTERROR_PREFIX = '';
  XTWARNING_PREFIX = '';

  ERRORDB = '/usr/lib/X11/XtErrorDB';
  var
    XtCXtToolkitError : TString;cvar;external libXT;

procedure _XtAllocError(para1:TString);cdecl;external libXT;
procedure _XtCompileResourceList(para1:TXtResourceList; para2:TCardinal);cdecl;external libXT;
function _XtMakeGeometryRequest(para1:TWidget; para2:PXtWidgetGeometry; para3:PXtWidgetGeometry; para4:PBoolean):TXtGeometryResult;cdecl;external libXT;
function _XtIsHookObject(para1:TWidget):TBoolean;cdecl;external libXT;
procedure _XtAddShellToHookObj(para1:TWidget);cdecl;external libXT;
procedure _XtGClistFree(dpy:PDisplay; pd:TXtPerDisplay);cdecl;external libXT;
procedure _XtGeoTab(para1:longint);cdecl;external libXT;
procedure _XtGeoTrace(widget:TWidget; para2:Pchar; args:array of const);cdecl;external libXT;
procedure _XtGeoTrace(widget:TWidget; para2:Pchar);cdecl;external libXT;

function CALLGEOTAT(f : longint) : longint;
function __XtMalloc(para1:dword):Pchar;cdecl;external libXT;
function __XtCalloc(para1:dword; para2:dword):Pchar;cdecl;external libXT;

//const
//  __XtMalloc = XtMalloc;  
//  __XtCalloc = XtCalloc;


  function XtDisplayOfObject(obj : longint) : longint;
  function XtScreenOfObject(obj : longint) : longint;
  function XtWindowOfObject(obj : longint) : longint;
  function XtIsManaged(obj : longint) : longint;
  function XtIsSensitive(obj : longint) : longint;
  function XtSetBits(dst,src,len : longint) : longint;
  function XtSetBit(dst,src : longint) : longint;
  //const
  //  _XBCOPYFUNC = _XtBcopy;

    function XtMemmove(dst,src,size : longint) : pointer;
  function XtBZero(dst,size : longint) : longint;
  function XtMemcmp(b1,b2,size : longint) : longint;


implementation

function XtDisplayOfObject(obj : longint) : longint;
var
   if_local1, if_local2 : longint;
begin
  if XtIsWidget(obj) then
    if_local1:=obj^.(core.(screen^.display))
  else
    if_local1:=_XtIsHookObject(obj);
  if if_local1 then
    if_local2:=(THookObject(obj))^.(hooks.(screen^.display))
  else
    if_local2:=(_XtWindowedAncestor(obj))^.(core.(screen^.display));
  XtDisplayOfObject:=if_local2;
end;

function XtScreenOfObject(obj : longint) : longint;
var
   if_local1, if_local2 : longint;
begin
  if XtIsWidget(obj) then
    if_local1:=object^.(core.screen)
  else
    if_local1:=_XtIsHookObject(obj);
  if if_local1 then
    if_local2:=(THookObject(obj))^.(hooks.screen)
  else
    if_local2:=(_XtWindowedAncestor(obj))^.(core.screen);
  XtScreenOfObject:=if_local2;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtWindowOfObject(obj : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsWidget(obj) then
    if_local1:=object
  else
    if_local1:=_XtWindowedAncestor(obj);
  XtWindowOfObject:=(if_local1)^.(core.window);
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsManaged(obj : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsRectObj(obj) then
    if_local1:=object^.(core.managed)
  else
    if_local1:=_False;
  XtIsManaged:=if_local1;
end;

{ was #define dname(params) para_def_expr }
{ argument types are unknown }
{ return type might be wrong }   
function XtIsSensitive(obj : longint) : longint;
var
   if_local1 : longint;
(* result types are not known *)
begin
  if XtIsRectObj(obj) then
    if_local1:=(object^.(core.sensitive)) and (@(obj^.(core.ancestor_sensitive)))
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
