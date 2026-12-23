; ウィンドウの表示領域を取得
GetWindowVisibleFrame(hwnd, &left, &top, &right, &bottom) {
    rect := Buffer(16, 0)
    if DllCall("dwmapi\DwmGetWindowAttribute", "Ptr", hwnd, "UInt", 9, "Ptr", rect, "UInt", 16, "Int") != 0
        return false
    left := NumGet(rect, 0, "Int")
    top := NumGet(rect, 4, "Int")
    right := NumGet(rect, 8, "Int")
    bottom := NumGet(rect, 12, "Int")
    return true
}

; ウィンドウを左右または中央に移動
WindowMove(horizontalDirection) {
    hwnd := WinExist("A")
    if !hwnd
        return
    monitor := DllCall("MonitorFromWindow", "Ptr", hwnd, "UInt", 2, "Ptr")
    info := Buffer(40, 0)
    NumPut("UInt", 40, info, 0)
    if !DllCall("GetMonitorInfo", "Ptr", monitor, "Ptr", info)
        return
    workLeft := NumGet(info, 20, "Int")
    workRight := NumGet(info, 28, "Int")
    WinGetPos(&x, &y, &w, &h, hwnd)
    if GetWindowVisibleFrame(hwnd, &frameLeft, &frameTop, &frameRight, &frameBottom) {
        leftOffset := frameLeft - x
        visibleWidth := frameRight - frameLeft
    } else {
        leftOffset := 0
        visibleWidth := w
    }
    centerX := workLeft + (workRight - workLeft - visibleWidth) // 2 - leftOffset
    if horizontalDirection = "left"
        newX := x <= centerX ? workLeft - leftOffset : centerX
    else
        newX := x < centerX ? centerX : workRight - visibleWidth - leftOffset
    WinMove(newX, y, , , hwnd)
}

; ウィンドウの高さを最大化
MaximizeWindowHeight() {
    hwnd := WinExist("A")
    if !hwnd
        return
    state := WinGetMinMax(hwnd)
    monitor := DllCall("MonitorFromWindow", "Ptr", hwnd, "UInt", 2, "Ptr")
    info := Buffer(40, 0)
    NumPut("UInt", 40, info, 0)
    if !DllCall("GetMonitorInfo", "Ptr", monitor, "Ptr", info)
        return
    workTop := NumGet(info, 24, "Int")
    workBottom := NumGet(info, 32, "Int")
    workHeight := workBottom - workTop
    WinGetPos(&x, &y, &w, &h, hwnd)
    if GetWindowVisibleFrame(hwnd, &frameLeft, &frameTop, &frameRight, &frameBottom) {
        topOffset := frameTop - y
        bottomOffset := y + h - frameBottom
        visibleY := frameTop
        visibleH := frameBottom - frameTop
    } else {
        topOffset := 0
        bottomOffset := 0
        visibleY := y
        visibleH := h
    }
    if state != 0 {
        WinRestore(hwnd)
        return
    }
    if visibleY = workTop && visibleH = workHeight {
        WinMaximize(hwnd)
        return
    }
    WinMove(x, workTop - topOffset, w, workHeight + topOffset + bottomOffset, hwnd)
}

F13 & Up::MaximizeWindowHeight()
F13 & Down::Send "#{Down}"
F13 & Left::WindowMove("left")
F13 & Right::WindowMove("right")

#HotIf GetKeyState("Shift")
F13 & Left::Send "+#{Left}"
F13 & Right::Send "+#{Right}"
F13 & Up::Send "+#{Up}"
F13 & Down::Send "+#{Down}"
#HotIf

#F8::WindowMove("left")
#F9::WindowMove("right")
#F10::MaximizeWindowHeight()
