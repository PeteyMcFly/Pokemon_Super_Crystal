    object_const_def ; object_event constants
    const LAV8F_MYSTICALMAN
    const LAV8F_SUICUNE

LavenderTower8Fchampions_MapScripts:
    db 2 ; scene scripts
    scene_script .DummyScene ; wLavTower8FSceneID
    scene_script .DummyScene2 ; SCENE_FINISHED

    db 0 ; callbacks

.DummyScene:
    end

.DummyScene2:
    end

Script_ApproachEusineFromLeft:
	special FadeOutMusic
	applymovement PLAYER, MovementData_ApproachEusineFromLeft
	sjump Lav8FEusineScript

Script_ApproachEusineFromRight:
	special FadeOutMusic
	applymovement PLAYER, MovementData_ApproachEusineFromRight
Lav8FEusineScript:
	turnobject LAV8F_MYSTICALMAN, LEFT
	opentext
	writetext LavMysticmanEusineSeenText
	waitbutton
	closetext
	winlosstext LavMysticmanEusineAfterBattleText, 0
	setlasttalked LAV8F_MYSTICALMAN
	loadtrainer MYSTICALMAN, EUSINE2
	startbattle
	dontrestartmapmusic
	reloadmapafterbattle
	setevent EVENT_BEAT_MYSTICALMAN_EUSINE2
    musicfadeout MUSIC_KIMONO_ENCOUNTER, 16
	opentext
	writetext LavMysticmanEusineBeatenText
	waitbutton
	closetext
	playsound SFX_ENTER_DOOR
	pause 30
	showemote EMOTE_SHOCK, PLAYER, 15
	turnobject LAV8F_MYSTICALMAN, UP
	pause 10
	turnobject PLAYER, UP
    pause 10
    special FadeBlackQuickly
	appear LAV8F_SUICUNE
    special FadeInQuickly
    pause 30
    cry SUICUNE
    pause 10
	applymovement LAV8F_SUICUNE, LAV8FMovementData_SuicuneLeaves
    special FadeBlackQuickly
	disappear LAV8F_MYSTICALMAN
    disappear LAV8F_SUICUNE
	pause 15
	special FadeInQuickly
	pause 30
    setscene SCENE_FINISHED
    end

MovementData_ApproachEusineFromLeft:
	step UP
	step UP
	turn_head RIGHT
	step_end

MovementData_ApproachEusineFromRight:
	step UP
	step LEFT
	step UP
	turn_head RIGHT
	step_end

LAV8FMovementData_SuicuneLeaves:
	set_sliding
	fast_jump_step LEFT
    fast_jump_step RIGHT
    fast_jump_step RIGHT
    fast_jump_step LEFT
    fast_jump_step LEFT
    fast_jump_step DOWN
    fast_jump_step RIGHT
    fast_jump_step DOWN
    fast_jump_step DOWN
	remove_sliding
	step_end

LavMysticmanEusineSeenText:
    text "I knew I would"
    line "see you here,"
    cont "<PLAY_G>!"

    para "What am I"
    line "doing here?"
    cont "..."

    para "When you defeated"
    line "SUICUNE at the"
    cont "TIN TOWER,"

    para "I honestly could"
    line "not take it."

    para "It drove me to"
    line "madness."

    para "I had been"
    line "tracking SUICUNE"
    
    para "for more than"
    line "a decade."

    para "And to see some"
    line "child accomplish"

    para "something that I"
    line "never could?"

    para "I could not"
    line "accept that fate."

    para "MORTY and some"
    line "of the other"

    para "elders in"
    line "ECRUTEAK CITY"

    para "told me about"
    line "this place."

    para "That there is"
    line "a powerful force"

    para "here on the old"
    line "remains of a PKMN"
    cont "burial ground."

    para "I found what"
    line "I was looking for."

    para "Let me show you"
    line "the awesome power"
    cont "of SUICUNE!!!"
    done

LavMysticmanEusineAfterBattleText:
    text "What!? NO WAY!"
    line "I have SUICUNE..."
    done

LavMysticmanEusineBeatenText:
    text "I am a fool,"
    line "<PLAY_G>."

    para "Sometimes you"
    line "can't tempt fate."

    para "Sometimes you"
    line "must accept"
    cont "your destiny."

    para "I am sorry,"
    line "<PLAY_G>."

    para "We can't change"
    line "the past, but we"

    para "still have control"
    line "over our future."

    para "Farewell,"
    line "<PLAY_G>."
    done

LavenderTower8Fchampions_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event 14, 1, LAV_RADIO_TOWER_7F, 3
    warp_event 15, 1, LAV_RADIO_TOWER_7F, 3
    warp_event  6, 1, LAV_RADIO_TOWER_9F, 1
    warp_event  7, 1, LAV_RADIO_TOWER_9F, 1

    db 2 ; coord events
    coord_event  6,  5, SCENE_DEFAULT, Script_ApproachEusineFromLeft
	coord_event  7,  5, SCENE_DEFAULT, Script_ApproachEusineFromRight

    db 0 ; bg events

    db 2 ; object events
    object_event  7,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Lav8FEusineScript, EVENT_BEAT_MYSTICALMAN_EUSINE2
    object_event  7,  2, SPRITE_SUICUNE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_LANCES_ROOM_OAK_AND_MARY
