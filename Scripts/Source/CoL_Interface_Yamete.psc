Scriptname CoL_Interface_Yamete extends Quest

CoL_PlayerSuccubusQuestScript Property CoL Auto

Event OnInit()
    RegisterForModEvent("CoL_GameLoad", "OnGameLoad")
    DetectYamete()
EndEvent

Function Log(string msg)
    CoL.Log("Interface - Yamete - " + msg)
EndFunction

Function DetectYamete()
    if Game.IsPluginInstalled("Yamete.esp") || Quest.GetQuest("Yam_Main")
        Log("Yamete Detected")
        GoToState("Installed")
    else
        GoToState("")
    endif
EndFunction

Function OnGameLoad()
    Utility.Wait(5)
    DetectYamete()
EndFunction

State Installed
    bool Function IsInterfaceActive()
        return true
    EndFunction
    bool Function knockdownActor(Actor akActor)
        if akActor == None || akActor.IsDead()
            return false
        endif
        Log("Knockdown " + akActor.GetDisplayName())
        Yamete.Knockdown(akActor, -1)
        return true
    endFunction
EndState

bool Function IsInterfaceActive()
    return false
EndFunction

bool Function knockdownActor(Actor akActor)
    return false
EndFunction
