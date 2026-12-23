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
; F13 + カーソル
;----------------------------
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

;----------------------------