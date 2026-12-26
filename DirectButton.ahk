#Requires AutoHotkey v2.0
#SingleInstance Force

clicks := 0

XButton2:: {
    global clicks
    clicks += 1
    SetTimer(MediaAction, -300)
}

MediaAction() {
    global clicks
    count := clicks
    clicks := 0
    switch count {
        case 1: Send("{Media_Play_Pause}")
        case 2: Send("{Media_Next}")
        case 3: Send("{Media_Prev}")
    }
}