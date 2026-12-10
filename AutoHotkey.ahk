; IMPORTANT INFO ABOUT GETTING STARTED: Lines that start with a
; semicolon, such as this one, are comments.  They are not executed.

;+ 	Shift
;^ 	Control
;! 	Alt
;# 	Windowsロゴキー 

;# LifeBook
;## ChgKey
;  LWinkey	->	F13(0x64)
;  RWinkey	->	F14(0x65)
;  ひらがな	->	F14(0x65)
;  Caps		->	F15(0x66) 
;## PowerToy
;  F15		->	Alt+Kanji


;----------------------------
; ウィンドウを左端 <-> 中央 に移動
;----------------------------
WindowMoveLeft:
    WinGet, hwnd, ID, A

    hMonitor := DllCall("MonitorFromWindow","Ptr",hwnd,"UInt",2,"Ptr")
    VarSetCapacity(mi,40)
    NumPut(40,mi,0,"UInt")
    DllCall("GetMonitorInfo","Ptr",hMonitor,"Ptr",&mi)

    workLeft := NumGet(mi,20,"Int")
    workRight := NumGet(mi,28,"Int")

    ScreenWidth := workRight-workLeft

    WinGetPos, x, y, w, h, A

    ; Use the visible frame to align windows without gaps.
    if (GetWindowVisibleFrame(hwnd, frameLeft, frameTop, frameRight, frameBottom)) {
        leftOffset := frameLeft - x
        visibleWidth := frameRight - frameLeft
    } else {
        leftOffset := 0
        visibleWidth := w
    }

    CenterX := workLeft + (ScreenWidth - visibleWidth) // 2 - leftOffset

    if (x <= CenterX) {
        NewX := workLeft - leftOffset
    } else {
        NewX := CenterX
    }

    WinMove, A, , NewX, y
Return


;----------------------------
; ウィンドウを右端 <-> 中央 に移動
;----------------------------
WindowMoveRight:
    WinGet, hwnd, ID, A

    hMonitor := DllCall("MonitorFromWindow","Ptr",hwnd,"UInt",2,"Ptr")
    VarSetCapacity(mi,40)
    NumPut(40,mi,0,"UInt")
    DllCall("GetMonitorInfo","Ptr",hMonitor,"Ptr",&mi)

    workLeft := NumGet(mi,20,"Int")
    workRight := NumGet(mi,28,"Int")

    ScreenWidth := workRight-workLeft

    WinGetPos, x, y, w, h, A

    ; Use the visible frame to align windows without gaps.
    if (GetWindowVisibleFrame(hwnd, frameLeft, frameTop, frameRight, frameBottom)) {
        leftOffset := frameLeft - x
        visibleWidth := frameRight - frameLeft
    } else {
        leftOffset := 0
        visibleWidth := w
    }

    CenterX := workLeft + (ScreenWidth - visibleWidth) // 2 - leftOffset
    RightX := workRight - visibleWidth - leftOffset

    if (x < CenterX) {
        NewX := CenterX
    } else {
        NewX := RightX
    }

    WinMove, A, , NewX, y
Return
;----------------------------


;----------------------------
; ウィンドウ高さ最大化
;----------------------------
MaximizeWindowHeight() {
    WinGet, hwnd, ID, A
    if !hwnd
        return

    ; 現在の状態を取得（0=通常,1=最小化,2=最大化）
    WinGet, state, MinMax, ahk_id %hwnd%

    ; モニターの作業領域高さを取得
    hMonitor := DllCall("MonitorFromWindow", "Ptr", hwnd, "UInt", 2, "Ptr")
    VarSetCapacity(mi, 40)
    NumPut(40, mi, 0, "UInt")  ; cbSize
    if !DllCall("GetMonitorInfo", "Ptr", hMonitor, "Ptr", &mi)
        return
    workTop    := NumGet(mi, 24, "Int")
    workBottom := NumGet(mi, 32, "Int")
    workHeight := workBottom - workTop

    ; 現在のウィンドウ位置／サイズ
    WinGetPos, x, y, w, h, ahk_id %hwnd%
    frameOk := GetWindowVisibleFrame(hwnd, frameLeft, frameTop, frameRight, frameBottom)
    if (frameOk) {
        topOffset := frameTop - y
        bottomOffset := (y + h) - frameBottom
        visibleY := frameTop
        visibleH := frameBottom - frameTop
    } else {
        topOffset := 0
        bottomOffset := 0
        visibleY := y
        visibleH := h
    }

    ; --- ① 通常状態 以外（最大化済みや最小化済み含む）は必ず Restore → 縦だけ最大化状態へ ---
    if (state != 0) {
        WinRestore, ahk_id %hwnd%
        return
    }

    ; --- ② 「縦だけ最大化済み」なら完全最大化 ---
    if (visibleY = workTop && visibleH = workHeight) {
        WinMaximize, ahk_id %hwnd%
        return
    }

    ; --- ③ 通常状態なら「縦だけ最大化」 ---
    newY := workTop - topOffset
    newH := workHeight + topOffset + bottomOffset
    WinMove, ahk_id %hwnd%, , x, newY, w, newH
}

GetWindowVisibleFrame(hwnd, ByRef left, ByRef top, ByRef right, ByRef bottom) {
    VarSetCapacity(rect, 16, 0)
    if (DllCall("dwmapi\DwmGetWindowAttribute", "Ptr", hwnd, "UInt", 9, "Ptr", &rect, "UInt", 16, "Int") != 0)
        return false

    left   := NumGet(rect, 0, "Int")
    top    := NumGet(rect, 4, "Int")
    right  := NumGet(rect, 8, "Int")
    bottom := NumGet(rect, 12, "Int")
    return true
}
;----------------------------


;----------------------------
;Onenote Arrow Up
;----------------------------
OnenoteArrowUp:
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 0, "UInt", 0)
    DllCall("keybd_event", "UChar", 0x26, "UChar", 0, "UInt", 2, "UInt", 0)
Return


;----------------------------
;Onenote Arrow Down
;----------------------------
OnenoteArrowDown:
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 0, "UInt", 0)
    DllCall("keybd_event", "UChar", 0x28, "UChar", 0, "UInt", 2, "UInt", 0)
Return
;----------------------------


acc_key := "Alt"

;----------------------------
;F13 [jilk] Cursor
;----------------------------

F13 & j::Left
F13 & i::Up
F13 & l::Right
F13 & k::Down

F13 & h::Home
F13 & vkBA::End

F13 & u::PgUp
F13 & o::PgDn

#If GetKeyState(acc_key, "P")
 F13 & j::Send {Blind}{Alt up}{Home}{Alt down}
 F13 & i::Send {Blind}{Alt up}{PgUp}{Alt down}
 F13 & l::Send {Blind}{Alt up}{End}{Alt down}
 F13 & k::Send {Blind}{Alt up}{PgDn}{Alt down}
#IF          

F13 & p::BS
F13 & [::DEL

F13 & BS::
	SetKeyDelay -1
	Send, {Del}
	return


;OneNote
SetTitleMatchMode,2
#IfWinActive, ahk_class Framework::CFrame
 F13 & i::
	Gosub, OnenoteArrowUp
	return
 F13 & k::
	GOsub, OnenoteArrowDown
	return
#IfWinActive


;----------------------------
;F13 WIN Key Emulate
;----------------------------
F13::LWin
F13 & e::
	SetKeyDelay -1
	Send, #e
	return
F13 & x::
	SetKeyDelay -1
	Send, #x
	return
F13 & r::
	SetKeyDelay -1
	Send, #r
	return
F13 & n::
	SetKeyDelay -1
	Send, #!n
	return
F13 & v::
	SetKeyDelay -1
	Send, #v
	return
F13 & Tab::
	SetKeyDelay -1
	Send, #{Tab}
	return

F13 & Up::
	SetKeyDelay -1
	MaximizeWindowHeight()
	return

F13 & Down::
	SetKeyDelay -1
	Send, #{Down}
	return

F13 & Left::
	Gosub, WindowMoveLeft
	return

F13 & Right::
	Gosub, WindowMoveRight
	return


#If GetKeyState("Shift")

 F13 & s::
	SetKeyDelay -1
	Send, +#s
	return

 F13 & Left::
	SetKeyDelay -1
	Send, +#{Left}
	return

 F13 & Right::
	SetKeyDelay -1
	Send, +#{Right}
	return

 F13 & Up::
	SetKeyDelay -1
	Send, +#{Up}
	return

 F13 & Down::
	SetKeyDelay -1
	Send, +#{Down}
	return

#IF


;----------------------------
;F13 IME
;----------------------------
F13 & Space::F15
	return


;----------------------------
;BS Delete
;----------------------------
SHIFT & BS::
	SetKeyDelay -1
	Send, {Del}
	return
;----------------------------


;----------------------------
;Options+用キー
;----------------------------
#F8::
	Gosub, WindowMoveLeft
return

#F9::
	Gosub, WindowMoveRight
return

#F10::
	MaximizeWindowHeight()
return

#F7::WinClose,A
Return
