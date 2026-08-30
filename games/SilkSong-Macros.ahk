; SilkSong Helper
SendMode Input
#SingleInstance Force
#Requires AutoHotkey v1

MouseMove, 18000, 18000 , 0, R

#IfWinActive ahk_exe Hollow Knight Silksong.exe

i::ShowInventory()

1::FireToolOne()

2::FireToolTwo()

F10::ShowHud()

F11::HideHud()
   
PgDn::Elegy()

PgUp::SilkSoar()

Home::Summon()

SilkSoar()
{
	Send {Down down}
	Send {RCtrl down}
	Sleep 1000
	Send {Down up}
	Send {RCtrl up}
}

Elegy()
{
	Send {Down down}
	Send {D down}
	Sleep 4000
	Send {Down up}
	Send {D up}
}

Summon()
{
	Send {Up down}
	Send {D down}
	Sleep 7000
	Send {Up up}
	Send {D up}
}

FireToolOne()
{
	Send {Up down}{RShift down}
	Sleep 50
	Send {RShift up}{Up up}
}

FireToolTwo()
{
	Send {Down down}{RShift down}
	Sleep 50
	Send {RShift up}{Down up}
}

ShowInventory()
{
	DoSend("Q")
	Sleep 150
	DoSend("[")
}

HideHud()
{
	DoSend("esc")
	DoSend("down")
	DoSend("enter")
	Sleep 200
	DoSend("enter")
	Sleep 200
	DoSend("down")
	DoSend("enter")
	DoSend("esc")
}

ShowHud()
{
	DoSend("esc")
	DoSend("down")
	DoSend("enter")
	Sleep 200
	DoSend("enter")
	Sleep 200
	DoSend("down")
	DoSend("enter")
	Sleep 50
	DoSend("enter")
	Sleep 50
	DoSend("enter")
	DoSend("esc")
}

DoSend(key)
{
	Send {%key% down}
	Sleep 100
	Send {%key% up}
	Sleep 50
}
