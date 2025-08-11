	#NoEnv
	; #Warn
	SendLevel 1
	SendMode Input
	SetWorkingDir %A_ScriptDir%
	;Process, close, ELDEN RING™
	SetTitleMatchMode, 2
	#MaxThreadsperHotkey 2
	CoordMode, Mouse, Screen
	CoordMode, Pixel, Screen
	CoordMode, Tooltip, Screen

	; Kill the game if game already running 
	Process, close, eldenring.exe
	Sleep, 400

	; Start the game 
	run, start_protected_game.exe, C:\Program Files (x86)\Steam\steamapps\common\ELDEN RING\Game

	; Wait for start button 
	WaitForImage("EldenRingStart.png",689,414, 704, 431, "Enter")

	; Wait for OK popup
	WaitForImageAndClick("EldenRingOK.png", 846, 601, 873, 611, 962, 611)

	; Wait for info popup
	WaitForImageAndClick("EldenRingInformation.png", 891, 742, 915, 753, 950, 749)

	; Wait for Start Again
	WaitForImageAndClick("EldenRingStart.png", 689, 414, 704, 431, 966, 808)

	; Wait for loading screen to disappear
	sleep, 5000
	loop, 1000 {
		Imagesearch, , , 148, 1018, 382, 1034, *115 *Transblack Next.png
			If (ErrorLevel = 1)
				break
			If (A_Index = 10000) && (ErrorLevel = 0) {
				run, MohgwinFarmClose
				Return
			}
	}

	Sleep 1000

	; Start Script 

	loop, 400 {
		If (A_Index = 1) {
				tooltip, RuneIcon.png search started, 1100, 800, 18
				SetTimer, RemoveToolTip18, -1000
			}
	ImageSearch, , ,1685, 1026, 1705, 1045, *55 *transblack RuneIcon.png
		If (ErrorLevel = 0){
				run, MohgwinFarm.ahk
				Sleep, 2000
				Send, {F7 down}
				Sleep, 50
				Send, {F7 up}
				tooltip, MohgwinFarmClose exited, 1000, 800, 17
				SetTimer, RemoveToolTip17, -1000
				Sleep, 1000
		break
		}
	}

	ExitApp

	;--- Functions ---

	RemoveToolTip17:
	ToolTip,,,,17
	return

	RemoveToolTip18:
	ToolTip,,,,18
	return

	WaitForImage(image, x1, y1, x2, y2, keyToSend := "") {
	Loop {
		Imagesearch,,, %x1%, %y1%, %x2%, %y2%, *25 *Transblack %image%
		If ( ErrorLevel = 0 ) {
			If (keyToSend != "") {
				Send, {%keyToSend% down}
				Sleep, 50
				Send, {%keyToSend% up}
				}
				Break
			}
			Sleep, 100
		}	
	}

	WaitForImageAndClick(image, x1, y1, x2, y2,clickX, clickY) {
	Loop {
		Imagesearch,,, %x1%, %y1%, %x2%, %y2%, *25 *Transblack %image%
		If ( ErrorLevel = 0 ) {
			MouseMove, %clickX%, %clickY%
			Sleep, 50
			Click
			Break 		
			}
				Sleep, 100
		}	
	}


			
			
