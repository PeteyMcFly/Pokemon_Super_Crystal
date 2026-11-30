    object_const_def ; object_event constants
    const LAVENDERTOWER6F_POKE_BALL
    const LAVENDERTOWER6F_PSYCHIC

LavenderTower6Felitefour_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

TrainerPsychicShikoku:
	trainer PSYCHIC_T, SHIKOKU, EVENT_BEAT_PSYCHIC_SHIKOKU, PsychicShikokuSeenText, PsychicShikokuBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PsychicShikokuAfterBattleText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER6F_PSYCHIC
	pause 15
	special FadeInQuickly
	pause 30
	end

PsychicShikokuSeenText:
    text "!!!"
    done

PsychicShikokuAfterBattleText:
    text "..."
    done

PsychicShikokuBeatenText:
    text "..."
    done

LavenderTower6FRareCandy:
    itemball RARE_CANDY

LavenderTower6Felitefour_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event 12, 0, LAV_RADIO_TOWER_5F, 3
    warp_event 13, 0, LAV_RADIO_TOWER_5F, 3
    warp_event  2, 0, LAV_RADIO_TOWER_7F, 1
    warp_event  3, 0, LAV_RADIO_TOWER_7F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 2 ; object events
    object_event  1,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower6FRareCandy, EVENT_LAVENDER_TOWER_6F_RARE_CANDY
    object_event  2,  3, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerPsychicShikoku, EVENT_BEAT_PSYCHIC_SHIKOKU
