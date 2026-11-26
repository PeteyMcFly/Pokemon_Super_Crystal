    object_const_def ; object_event constants

LavenderTower9Ftower_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

LavenderTower9Ftower_MapEvents:
    db 0, 0 ; filler

    db 2 ; warp events
    warp_event  8, 21, LAV_RADIO_TOWER_8F, 3
    warp_event  9, 21, LAV_RADIO_TOWER_8F, 3

    db 0 ; coord events

    db 0 ; bg events

    db 0 ; object events
