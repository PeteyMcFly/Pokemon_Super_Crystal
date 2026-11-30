    object_const_def ; object_event constants
    const LAVENDERTOWER3F_POKE_BALL
    const LAVENDERTOWER3F_SCIENTIST

LavenderTower3Ffacility_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

TrainerScientistHonshu:
	trainer SCIENTIST, HONSHU, EVENT_BEAT_SCIENTIST_HONSHU, ScientistHonshuSeenText, ScientistHonshuBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext ScientistHonshuAfterBattleText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER3F_SCIENTIST
	pause 15
	special FadeInQuickly
	pause 30
	end

ScientistHonshuSeenText:
    text "!!!"
    done

ScientistHonshuAfterBattleText:
    text "..."
    done

ScientistHonshuBeatenText:
    text "..."
    done

LavenderTower3FMaxRevive:
    itemball MAX_REVIVE

LavenderTower3Ffacility_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event  2, 9, LAV_RADIO_TOWER_2F, 2
    warp_event  3, 9, LAV_RADIO_TOWER_2F, 2
    warp_event 12, 9, LAV_RADIO_TOWER_4F, 1
    warp_event 13, 9, LAV_RADIO_TOWER_4F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 2 ; object events
    object_event 15,  4, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower3FMaxRevive, EVENT_LAVENDER_TOWER_3F_MAX_REVIVE
    object_event 10,  6, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerScientistHonshu, EVENT_BEAT_SCIENTIST_HONSHU