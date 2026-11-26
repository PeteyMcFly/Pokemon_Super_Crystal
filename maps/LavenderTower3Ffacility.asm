    object_const_def ; object_event constants

LavenderTower3Ffacility_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

LavenderTower3Ffacility_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event  2, 9, LAV_RADIO_TOWER_2F, 2
    warp_event  3, 9, LAV_RADIO_TOWER_2F, 2
    warp_event 12, 9, LAV_RADIO_TOWER_4F, 1
    warp_event 13, 9, LAV_RADIO_TOWER_4F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 0 ; object events
