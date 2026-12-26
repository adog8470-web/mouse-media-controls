#Requires AutoHotkey v2.0
#SingleInstance Ignore

pressInterval := 300
pressCount := 0
lastPressAt := 0
mediaKeys := ["Media_Play_Pause", "Media_Next", "Media_Prev"]

; X-Mouse sends F24 for the front thumb button. A registered keyboard hotkey
; leaves mouse input to X-Mouse and avoids installing another mouse hook.
F24:: {
    global pressCount, lastPressAt
    Critical

    ; Finish an expired sequence even if Windows has delayed the timer callback.
    now := A_TickCount
    if pressCount && ((now - lastPressAt) & 0xFFFFFFFF) >= pressInterval
        SendMediaAction()

    lastPressAt := now
    pressCount += 1
    if pressCount = mediaKeys.Length
        SendMediaAction()
    else
        SetTimer SendMediaAction, -pressInterval
}

SendMediaAction() {
    global pressCount
    Critical
    SetTimer SendMediaAction, 0
    if pressCount = 0
        return

    key := mediaKeys[pressCount]
    pressCount := 0
    Send "{" key "}"
}
