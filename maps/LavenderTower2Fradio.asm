    object_const_def ; object_event constants

LavenderTower2Fradio_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

LavenderTower2Fradio_MapEvents:
    db 0, 0 ; filler

    db 2 ; warp events
    warp_event 13, 0, LAV_RADIO_TOWER_1F, 3
    warp_event  2, 0, LAV_RADIO_TOWER_3F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 0 ; object events
