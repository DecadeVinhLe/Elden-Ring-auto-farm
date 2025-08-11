; Optimized AutoHotkey Script for Elden Ring Rune Farming
#NoEnv
#Warn
#SingleInstance Force
Process, Priority, , high
SendMode Input
SetWorkingDir %A_ScriptDir%
SetTitleMatchMode, 2
#MaxThreadsPerHotkey 2
CoordMode, Mouse, Screen
CoordMode, Pixel, Screen
CoordMode, ToolTip, Screen

WinGetPos, WinX, WinY, WinW, winH, ELDEN RING™
if (WinX != 0)
    WinMove, ELDEN RING™, , 0, 0

SetBatchLines, -1
WinActivate, ELDEN RING™

#IfWinActive, ELDEN RING™
xposList := [[1750, 1771], [1761, 1782], [1772, 1793], [1783, 1805], [1794, 1816],
                [1806, 1827], [1817, 1840], [1830, 1850], [1843, 1865]]

score := 0
score0 := 0
score0reload := 0

F6::Reload
F8::ExitApp
F9::Pause
F7::Gosub main
F10::
    ToolTip, Debug`nErrorLevel: %ErrorLevel%`nscore: %score%`nscore0: %score0%, 100, 100
    SetTimer, RemoveToolTip, -3000
return

main:
previousscore := score
loop {
    ; Reset keys
    Sleep 50
    Send, {r up}{e up}{f up}{g up}{w up}{a up}{d up}{o up}
    Sleep 50
    Send, {g down}
    Sleep 30
    Send, {g up}

    ; Compass Check
    success := false
    Loop, 300 {
        ImageSearch,,, 1802, 100, 1816, 119, *25 *transblack Compass.png
        if (ErrorLevel = 0) {
            success := true
            break
        }
        Sleep 10
    }
    if (!success) {
        Tooltip, ❌ Failed compass check, restarting...
        Sleep 1000
        KeyReleaseCleanup()
        continue
    }

    Send, {f down}
    Sleep 30
    Send, {f up}
    Sleep 30
    Loop, 100 {
        KeyReleaseCleanup()
        ImageSearch,,, 85, 150, 105, 970, *25 *transblack Gracelist.png
        if (ErrorLevel = 0)
            break
        if (A_Index = 100) {
            Sleep 30
            Send, {f up}
            Sleep 30
            Send, {f down}
            Sleep 30
            Send, {f up}
            Sleep 30
            break
        }
    }

    Send, {e down}
    Sleep 30
    Send, {e up}
    Sleep 30
    Loop, 100 {
        ImageSearch,,, 1151, 582, 1162, 592, *115 *transblack travelCancel.png
        if (ErrorLevel = 0) {
            Send, {e down}
            Sleep 30
            Send, {e up}
            break
        }
    }

    Send, {e down}
    Sleep 1000
    Loop, 1000 {
        ImageSearch,,, 148, 1018, 382, 1034, *55 *transblack Next.png
        if (ErrorLevel = 1 && A_Index = 1) {
            Send, {e up}
            Sleep 145
            Send, {e down}
            Sleep 1000
            break
        }
        if (A_Index = 1000 && ErrorLevel = 0) {
            Run, MoghwinFarmTSch
            Process, WaitClose, MoghwinFarmTSch
            ExitApp
        }
    }

    Sleep 500
    Loop, 400 {
        ImageSearch,,, 1685, 1026, 1705, 1045, *55 *transblack RuneIcon.png
        if (ErrorLevel = 0) {
            Sleep 2000
            score := GetScore(xposList)
            sessiontotal := score - previousscore
            Tooltip, score = %score%`nsession total = %sessiontotal%, 900, 900
            SetTimer, RemoveToolTip, -2000
            
            if (score0 = 0) {
                Tooltip, score0reload = %score0reload%`nscore = %score0%, 400, 100, 2
                SetTimer, RemoveToolTip2, -4000
                break
            }
            if (score0 = 1) {
                Tooltip, score0 = %score0%`nscore0reload = %score0reload%`nscore < 150000, 600, 300, 2
                SetTimer, RemoveToolTip2, -4000
                break
            }
            if (score > 150000) {
                if (score < 290000) {
                    Tooltip, score0 = %score0%`nscore0reload = %score0reload%`nExitApp, 700, 400, 2
                    SetTimer, RemoveToolTip2, -4000
                    ExitApp
                } else {
                    score -= 0
                    score0reload := 0
                    break
                }
            }
            if (score = 0) {
                score0 += 1
                Tooltip, score = 0`nscore0 = %score0%`nscore0reload = %score0reload%, 800, 500, 2
                break
            }
        }
    }

    if (ErrorLevel = 1) {
        if (A_Index = 1) {
            Send, {e down}
            Sleep 50
            Send, {e up}
            Sleep 350
        }
        if (A_Index = 400) {
            if (score0 = 2) {
                Tooltip, score0 = %score0%`nscore0reload = %score0reload%`nExitApp, 900, 600, 2
                SetTimer, RemoveToolTip2, -4000
                ExitApp
            }
            if (score0reload > 0) {
                Tooltip, Continue, 1000, 700, 2
                SetTimer, RemoveToolTip2, -4000
                continue
            }
            score += 1
            Tooltip, A_Index = 400, 1100, 800, 2
        }
    }

    Sleep 60
    Send, {e up}
    Sleep 450
    ImageSearch,,, 862, 908, 927, 920, *55 *transblack YRetrieve.png
    if (ErrorLevel = 0) {
        Send, {e down}
        Sleep 50
        Send, {e up}
        Sleep 550
        if (score0 > 0) {
            score0reload := 0
            score0 := 0
        }
    }

    ; Zigzag into position
    Send, {e up}
    Sleep 300
    Send, {w down}
    Sleep 30
    Send, {space down}
    Sleep 1760
    Send, {a down}
    Sleep 1000
    Send, {a up}
    Sleep 1400
    Send, {a down}
    Sleep 400
    Send, {space up}{a up}{d down}
    Sleep 140
    Send, {d up}{w up}
    Sleep 50

    Loop, 500 {
        PixelSearch, PixelX, PixelY, 820, 400, 821, 600, 0x6EB0CF, 35, fast
        if (ErrorLevel = 1) {
            SoundBeep, 500
            Send, {w down}{d down}
            Sleep 30
            Send, {d up}{w up}
            break
        } else {
            SoundBeep, 1000
            ToolTip, %PixelX% %PixelY%, PixelX, PixelY
            SetTimer, RemoveToolTip, -3000
            break
        }
    }

    ; Activate relic sword skill
    Send, {TAB down}
    Sleep 30
    Send, {TAB up}
    Sleep 6500
}
return

RemoveToolTip:
ToolTip
return

RemoveToolTip2:
ToolTip
return

KeyReleaseCleanup() {
    Send, {r up}{e up}{f up}{g up}{w up}{a up}{d up}{o up}
}

GetScore(xposList) {
    score := ""
    for each, xpos in xposList {
        digitFound := false
        Loop, 11 {
            digit := A_Index - 1
            image := "Digit" digit ".png"
            ImageSearch,,, xpos.1, 1025, xpos.2, 1047, *115 *transblack %image%
            if (ErrorLevel = 0) {
                if (digit = 10)
                    digit := 0
                score .= digit
                digitFound := true
                break
            }
        }
        if (!digitFound)
            score .= "_"
    }
    return score
}

RShift::ExitApp
#IfWinActive