    object_const_def ; object_event constants

LavenderTower6Felitefour_MapScripts:
    db 0 ; scene scripts

    db 0 ; callbacks

LavenderTower6Felitefour_MapEvents:
    db 0, 0 ; filler

    db 4 ; warp events
    warp_event 12, 0, LAV_RADIO_TOWER_5F, 3
    warp_event 13, 0, LAV_RADIO_TOWER_5F, 3
    warp_event  2, 0, LAV_RADIO_TOWER_7F, 1
    warp_event  3, 0, LAV_RADIO_TOWER_7F, 1

    db 0 ; coord events

    db 0 ; bg events

    db 0 ; object events
