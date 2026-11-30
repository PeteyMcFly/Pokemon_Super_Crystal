    object_const_def ; object_event constants
    const LAVENDERTOWER4F_POKE_BALL
    const LAVENDERTOWER4F_BURGLAR

LavenderTower4Funderground_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

TrainerBurglarHokkaido:
	trainer BURGLAR, HOKKAIDO, EVENT_BEAT_BURGLAR_HOKKAIDO, BurglarHokkaidoSeenText, BurglarHokkaidoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BurglarHokkaidoAfterBattleText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER4F_BURGLAR
	pause 15
	special FadeInQuickly
	pause 30
	end

BurglarHokkaidoSeenText:
    text "!!!"
    done

BurglarHokkaidoAfterBattleText:
    text "..."
    done

BurglarHokkaidoBeatenText:
    text "..."
    done

LavRadioTower4Notice:
	jumptext LavRadioTower4NoticeText

LavRadioTower4NoticeText:
    text "HEY!"

    para "Wait... no."
    line "Nothing here."
    done

LavenderTower4FPPUp:
    itemball PP_UP

LavenderTower4Funderground_MapEvents:
    db 0, 0 ; filler

    db 3 ; warp events
    warp_event 12, 0, LAV_RADIO_TOWER_3F, 3
    warp_event 11, 0, LAV_RADIO_TOWER_3F, 3
    warp_event  3, 6, LAV_RADIO_TOWER_5F, 1

    db 0 ; coord events

    db 2 ; bg events
    bg_event  2,  1, BGEVENT_READ, LavRadioTower4Notice
    bg_event  8,  5, BGEVENT_READ, LavRadioTower4Notice

    db 2 ; object events
    object_event  9,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower4FPPUp, EVENT_LAVENDER_TOWER_4F_PP_UP
    object_event  1,  8, SPRITE_PHARMACIST, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerBurglarHokkaido, EVENT_BEAT_BURGLAR_HOKKAIDO