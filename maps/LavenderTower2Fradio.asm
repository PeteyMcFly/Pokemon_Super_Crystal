    object_const_def ; object_event constants
    const LAVENDERTOWER2F_POKE_BALL
    const LAVENDERTOWER2F_COLUMBO

LavenderTower2Fradio_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

ColumboLavenderTowerScript:
	opentext
	writetext ColumboLavenderText
	waitbutton
	closetext
    special FadeBlackQuickly
	disappear LAVENDERTOWER2F_COLUMBO
	pause 15
	special FadeInQuickly
	pause 30
	end

ColumboLavenderText:
    text "Oh heya there"
    line "kid! What are"
    cont "you doing here?"

    para "I've just"
    line "finished up an"
    
    para "investigation"
    line "here at the old"
    cont "RADIO TOWER."

    para "Nah, sorry kid."
    line "I can't really"
    cont "tell you what"

    para "the heck is"
    line "going on here."

    para "There are some"
    line "reports here"
    
    para "left on the"
    line "tables that can"
    cont "clue you in."

    para "This thing is"
    line "above my paygrade!"

    para "I chase after"
    line "criminals, not"
    cont "the supernatural!"

    para "In fact kid, I"
    line "even get scared"

    para "when things go"
    line "bump in the day!"

    para "I'll be heading"
    line "back to SAFFRON"
    cont "CITY soon."

    para "Be careful here,"
    line "kid. This place"

    para "Is a lot more"
    line "dangerous than"

    para "the TEAM ROCKET"
    line "bozos you took"

    cont "out in the other"
    cont "RADIO TOWER."
    done

LavRadioTower2Notice:
	jumptext LavRadioTower2NoticeText

LavRadioTower2Memo1:
	jumptext LavRadioTower2Memo1Text

LavRadioTower2Memo2:
	jumptext LavRadioTower2Memo2Text

LavRadioTower2NoticeText:
    text "NOTICE! to all"
    line "Radio Tower"
    cont "personnel:"

    para "If you detect"
    line "any strange"
    cont "anomolies,"

    para "please report"
    line "to management."

    para "Your cooperation"
    line "is appreciated."
    done

LavRadioTower2Memo1Text:

    text "Lavender Radio"
    line "Tower report,"
    cont "part one:"

    para "Strange activity"
    line "has been detected"

    para "in the radio"
    line "tower's upper"
    cont "floors and rooms."

    para "Employees have"
    line "reported seeing"

    para "strange static"
    line "and sounds,"

    para "and objects"
    line "moving on their"
    cont "own."

    para "Personnel have"
    line "also reported"

    para "getting lost"
    line "or trapped in"

    para "rooms and places"
    line "that they don't"
    cont "recognize."

    para "Management is"
    line "investigating"
    cont "the situation."
    done

LavRadioTower2Memo2Text:

    text "Lavender Radio"
    line "Tower report,"
    cont "part two:"

    para "The old CRONE"
    line "AGATHA was right."

    para "We should have"
    line "listened to her."

    para "There is something"
    line "seriously wrong"

    para "with the radio"
    line "tower and floors."

    para "Internal memos"
    line "show that the"

    para "The CRONE warned"
    line "us 3 years ago"

    para "not to build"
    line "the radio tower"

    para "over the old"
    line "PKMN graveyard."

    para "Our internal"
    line "investigation"

    para "came up short,"
    line "however, we know"
    cont "a few key things."

    para "While we can"
    line "continue our"
    cont "operations here"

    para "in a limited"
    line "capacity, one"
    cont "thing is certain:"

    para "There is something"
    line "on the roof of"

    para "The Radio Tower"
    line "that is causing"

    para "some horrible warp"
    line "in space and time."

    para "ALL PERSONNEL:"
    line "EVACUATE."
    done

LavenderTower2FFullRestore:
    itemball FULL_RESTORE

LavenderTower2Fradio_MapEvents:
    db 0, 0 ; filler

    db 2 ; warp events
    warp_event 13, 0, LAV_RADIO_TOWER_1F, 3
    warp_event  2, 0, LAV_RADIO_TOWER_3F, 1

    db 0 ; coord events

    db 3 ; bg events
    bg_event  5,  0, BGEVENT_READ, LavRadioTower2Notice
    bg_event  7,  8, BGEVENT_READ, LavRadioTower2Memo1
    bg_event  13,  8, BGEVENT_READ, LavRadioTower2Memo2

    db 2 ; object events
    object_event 13,  7, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, LavenderTower2FFullRestore, EVENT_LAVENDER_TOWER_2F_FULL_RESTORE
    object_event  5,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, ColumboLavenderTowerScript, -1
