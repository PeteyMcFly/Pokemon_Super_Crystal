    object_const_def ; object_event constants
    const LAVENDERTOWER5F_POKE_BALL
    const LAVENDERTOWER5F_MEDIUM

LavenderTower5Fstation_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

TrainerMediumKyushu:
	trainer MEDIUM, KYUSHU, EVENT_BEAT_MEDIUM_KYUSHU, MediumKyushuSeenText, MediumKyushuBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumKyushuAfterBattleText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER5F_MEDIUM
	pause 15
	special FadeInQuickly
	pause 30
	end

MediumKyushuSeenText:
    text "!!!"
    done

MediumKyushuAfterBattleText:
    text "..."
    done

MediumKyushuBeatenText:
    text "..."
    done

LavenderTower5FSacredAsh:
    itemball SACRED_ASH

LavenderTower5FHiddenRareCandy:
    hiddenitem RARE_CANDY, EVENT_LAVENDER_TOWER_5F_HIDDEN_RARE_CANDY

LavenderTower5Fstation_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event  2, 9, LAV_RADIO_TOWER_4F, 3
    warp_event  3, 9, LAV_RADIO_TOWER_4F, 3
    warp_event 12, 9, LAV_RADIO_TOWER_6F, 1
    warp_event 13, 9, LAV_RADIO_TOWER_6F, 1

    db 0 ; coord events

    db 1 ; bg events
    bg_event 14,  1, BGEVENT_ITEM, LavenderTower5FHiddenRareCandy

    db 2 ; object events
    object_event  7,  8, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower5FSacredAsh, EVENT_LAVENDER_TOWER_5F_SACRED_ASH
    object_event  8,  5, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerMediumKyushu, EVENT_BEAT_MEDIUM_KYUSHU
