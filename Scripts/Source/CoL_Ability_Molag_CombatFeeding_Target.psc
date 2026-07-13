Scriptname CoL_Ability_Molag_CombatFeeding_Target extends activemagiceffect

CoL_Interface_Yamete Property iYamete auto
Perk Property CombatFeeding_Active auto
CoL_PlayerSuccubusQuestScript Property CoL Auto

Event OnEffectStart(Actor akTarget, Actor akCaster)
    EnsureYameteInterface()
    if iYamete && iYamete.knockdownActor(akTarget)
        CoL.playerRef.RemovePerk(CombatFeeding_Active)
    endif
EndEvent

Function EnsureYameteInterface()
    Quest yameteInterface = Quest.GetQuest("CoL_Interface_Yamete")
    if yameteInterface && !yameteInterface.IsRunning()
        yameteInterface.Start()
    endif
EndFunction
