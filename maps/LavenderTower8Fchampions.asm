    object_const_def ; object_event constants

LavenderTower8Fchampions_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

LavenderTower8Fchampions_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event 14, 1, LAV_RADIO_TOWER_7F, 3
    warp_event 15, 1, LAV_RADIO_TOWER_7F, 3
    warp_event  6, 1, LAV_RADIO_TOWER_9F, 1
    warp_event  7, 1, LAV_RADIO_TOWER_9F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 0 ; object events
