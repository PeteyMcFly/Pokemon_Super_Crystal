    object_const_def ; object_event constants
    const LAVENDERTOWER7F_POKE_BALL
    const LAVENDERTOWER7F_SAGE

LavenderTower7Flab_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

TrainerSageRyukyu:
	trainer SAGE, RYUKYU, EVENT_BEAT_SAGE_RYUKYU, SageRyukyuSeenText, SageRyukyuBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SageRyukyuAfterBattleText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER7F_SAGE
	pause 15
	special FadeInQuickly
	pause 30
	end

SageRyukyuSeenText:
    text "!!!"
    done

SageRyukyuAfterBattleText:
    text "..."
    done

SageRyukyuBeatenText:
    text "..."
    done

LavRadioTower7Scroll1:
    jumptext LavRadioTower7Scroll1Text

LavRadioTower7Scroll2:
    jumptext LavRadioTower7Scroll2Text

LavRadioTower7Board:
    jumptext LavRadioTower7BoardText

LavRadioTower7Scroll1Text:
    text "Some excerpts"
    line "from the Kojiki."
    done

LavRadioTower7Scroll2Text:
    text "Some excerpts"
    line "from the"
    cont "Nihon Shoki."
    done

LavRadioTower7BoardText:
    text "Some extremely"
    line "bizarre writings"
    cont "and scribblings."

    para "It looks almost"
    line "alien, or inhuman."
    done

LavenderTower7FMasterBall:
    itemball MASTER_BALL

LavenderTower7Flab_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event  2, 9, LAV_RADIO_TOWER_6F, 3
    warp_event  3, 9, LAV_RADIO_TOWER_6F, 3
    warp_event 12, 9, LAV_RADIO_TOWER_8F, 1
    warp_event 13, 9, LAV_RADIO_TOWER_8F, 1

    db 0 ; coord events

    db 6 ; bg event
    bg_event  2,  0, BGEVENT_READ, LavRadioTower7Scroll1
    bg_event  3,  0, BGEVENT_READ, LavRadioTower7Scroll1
    bg_event 10,  0, BGEVENT_READ, LavRadioTower7Scroll2
    bg_event 11,  0, BGEVENT_READ, LavRadioTower7Scroll2
    bg_event 13,  0, BGEVENT_READ, LavRadioTower7Board
    bg_event 14,  0, BGEVENT_READ, LavRadioTower7Board

    db 2 ; object events
    object_event 10,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower7FMasterBall, EVENT_LAVENDER_TOWER_7F_MASTER_BALL
    object_event  7,  6, SPRITE_SAGE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerSageRyukyu, EVENT_BEAT_SAGE_RYUKYU

