; Généré par tools/make_entetes.py (ne pas modifier à la main) : les menus dessinés, dans chaque langue

; Selon wActiveLanguage, sans l'anglais : les listes qui changent (la liste, la sienne ; $00 : la fin)
balladeLangGfxHeaders:
	.dw langGfxHeadersFr langGfxHeadersPt langGfxHeadersDe langGfxHeadersEs

; Français
langGfxHeadersFr:
	.db GFXH_FILE_MENU_WITH_MESSAGE_SPEED
	.dw langGfxHeaderFr_FILE_MENU_WITH_MESSAGE_SPEED
	.db GFXH_FILE_MENU
	.dw langGfxHeaderFr_FILE_MENU
	.db GFXH_FILE_MENU_COPY
	.dw langGfxHeaderFr_FILE_MENU_COPY
	.db GFXH_FILE_MENU_ERASE
	.dw langGfxHeaderFr_FILE_MENU_ERASE
	.db GFXH_NAME_ENTRY
	.dw langGfxHeaderFr_NAME_ENTRY
	.db GFXH_NEW_FILE_OPTIONS
	.dw langGfxHeaderFr_NEW_FILE_OPTIONS
	.db GFXH_SAVE_MENU_GFX
	.dw langGfxHeaderFr_SAVE_MENU_GFX
	.db GFXH_GAME_OVER_GFX
	.dw langGfxHeaderFr_GAME_OVER_GFX
	.db GFXH_QUIT_GFX
	.dw langGfxHeaderFr_QUIT_GFX
	.db GFXH_DONE
	.dw langGfxHeaderFr_DONE
	.db GFXH_ERROR_TEXT
	.dw langGfxHeaderFr_ERROR_TEXT
	.db GFXH_INVENTORY_SCREEN
	.dw langGfxHeaderFr_INVENTORY_SCREEN
	.db GFXH_DUNGEON_1_BLURB
	.dw langGfxHeaderFr_DUNGEON_1_BLURB
	.db GFXH_DUNGEON_2_BLURB
	.dw langGfxHeaderFr_DUNGEON_2_BLURB
	.db GFXH_DUNGEON_3_BLURB
	.dw langGfxHeaderFr_DUNGEON_3_BLURB
	.db GFXH_DUNGEON_4_BLURB
	.dw langGfxHeaderFr_DUNGEON_4_BLURB
	.db GFXH_DUNGEON_5_BLURB
	.dw langGfxHeaderFr_DUNGEON_5_BLURB
	.db GFXH_DUNGEON_6_BLURB
	.dw langGfxHeaderFr_DUNGEON_6_BLURB
	.db GFXH_DUNGEON_7_BLURB
	.dw langGfxHeaderFr_DUNGEON_7_BLURB
	.db GFXH_DUNGEON_8_BLURB
	.dw langGfxHeaderFr_DUNGEON_8_BLURB
	.db GFXH_DUNGEON_B_BLURB
	.dw langGfxHeaderFr_DUNGEON_B_BLURB
	.db GFXH_DUNGEON_9_BLURB
	.dw langGfxHeaderFr_DUNGEON_9_BLURB
	.db $00
langGfxHeaderFr_FILE_MENU_WITH_MESSAGE_SPEED:
	m_GfxHeader map_file_menu_message_speed, w4TileMap+$240
	m_GfxHeader flg_file_menu_message_speed, w4AttributeMap+$240
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_fr, $9200
	m_GfxHeader gfx_pickafile_2_fr, $8801
	m_GfxHeader gfx_copy_fr, $8a01
	m_GfxHeader gfx_erase_fr, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderFr_FILE_MENU:
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_fr, $9200
	m_GfxHeader gfx_pickafile_2_fr, $8801
	m_GfxHeader gfx_copy_fr, $8a01
	m_GfxHeader gfx_erase_fr, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderFr_FILE_MENU_COPY:
	m_GfxHeader gfx_copywhatwhere_fr, $8801
	m_GfxHeader gfx_quit_2_fr, $8a01
	m_GfxHeader gfx_copy_fr, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_copy, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_copy, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderFr_FILE_MENU_ERASE:
	m_GfxHeader gfx_pickafile_fr, $8801
	m_GfxHeader gfx_quit_2_fr, $8a01
	m_GfxHeader gfx_erase_fr, $8aa1
	m_GfxHeaderEnd
langGfxHeaderFr_NAME_ENTRY:
	m_GfxHeader gfx_name_fr, $8801
	m_GfxHeader map_name_entry_top, w4TileMap
	m_GfxHeader flg_name_entry_top, w4AttributeMap
	m_GfxHeader map_name_entry_middle, w4TileMap+$0a0
	m_GfxHeader flg_name_entry_middle, w4AttributeMap+$0a0
	m_GfxHeader map_name_entry_bottom, w4TileMap+$1e0
	m_GfxHeader flg_name_entry_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderFr_NEW_FILE_OPTIONS:
	m_GfxHeader gfx_newfilescreen_fr, $8801
	m_GfxHeaderEnd
langGfxHeaderFr_SAVE_MENU_GFX:
	m_GfxHeader gfx_savescreen_fr, $8801
	m_GfxHeaderEnd
langGfxHeaderFr_GAME_OVER_GFX:
	m_GfxHeader gfx_gameover_fr, $8801
	m_GfxHeaderEnd
langGfxHeaderFr_QUIT_GFX:
	m_GfxHeader gfx_quit_fr, $8a01
	m_GfxHeaderEnd
langGfxHeaderFr_DONE:
	m_GfxHeader gfx_done_fr, $8801
	m_GfxHeaderEnd
langGfxHeaderFr_ERROR_TEXT:
	m_GfxHeader gfx_error_fr, $8801
	m_GfxHeaderEnd
langGfxHeaderFr_INVENTORY_SCREEN:
	m_GfxHeader gfx_inventory_hud_1, $8000
	m_GfxHeader spr_present_past_symbols, $8300
	m_GfxHeader spr_quest_items_5, $8400
	m_GfxHeader spr_map_compass_keys_bookofseals, $8600
	m_GfxHeader gfx_save_fr, $8600
	m_GfxHeader gfx_blank, $8800
	m_GfxHeader gfx_rings, $8a00
	m_GfxHeader gfx_inventory_hud_2, $8e00
	m_GfxHeader spr_item_icons_1_spr, $8001
	m_GfxHeader spr_item_icons_2, $8201
	m_GfxHeader spr_item_icons_3, $8401
	m_GfxHeader spr_essences, $8601
	m_GfxHeader spr_quest_items_1, $8801
	m_GfxHeader spr_quest_items_2, $8a01
	m_GfxHeader spr_quest_items_3, $8c01
	m_GfxHeader spr_quest_items_4, $8e01
	m_GfxHeader map_inventory_textbar, w4TileMap+$1e0
	m_GfxHeader flg_inventory_textbar, w4AttributeMap+$1e0
	m_GfxHeader map_inventory_screen_1, w4TileMap+$040
	m_GfxHeader flg_inventory_screen_1, w4AttributeMap+$040
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_1_BLURB:
	m_GfxHeader gfx_blurb_d1_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_2_BLURB:
	m_GfxHeader gfx_blurb_d2_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_3_BLURB:
	m_GfxHeader gfx_blurb_d3_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_4_BLURB:
	m_GfxHeader gfx_blurb_d4_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_5_BLURB:
	m_GfxHeader gfx_blurb_d5_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_6_BLURB:
	m_GfxHeader gfx_blurb_d6_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_7_BLURB:
	m_GfxHeader gfx_blurb_d7_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_8_BLURB:
	m_GfxHeader gfx_blurb_d8_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_B_BLURB:
	m_GfxHeader gfx_blurb_terrier_fr, $8c00
	m_GfxHeaderEnd
langGfxHeaderFr_DUNGEON_9_BLURB:
	m_GfxHeader gfx_blurb_fosse_fr, $8c00
	m_GfxHeaderEnd

; Português
langGfxHeadersPt:
	.db GFXH_FILE_MENU_WITH_MESSAGE_SPEED
	.dw langGfxHeaderPt_FILE_MENU_WITH_MESSAGE_SPEED
	.db GFXH_FILE_MENU
	.dw langGfxHeaderPt_FILE_MENU
	.db GFXH_FILE_MENU_COPY
	.dw langGfxHeaderPt_FILE_MENU_COPY
	.db GFXH_FILE_MENU_ERASE
	.dw langGfxHeaderPt_FILE_MENU_ERASE
	.db GFXH_NAME_ENTRY
	.dw langGfxHeaderPt_NAME_ENTRY
	.db GFXH_NEW_FILE_OPTIONS
	.dw langGfxHeaderPt_NEW_FILE_OPTIONS
	.db GFXH_SAVE_MENU_GFX
	.dw langGfxHeaderPt_SAVE_MENU_GFX
	.db GFXH_GAME_OVER_GFX
	.dw langGfxHeaderPt_GAME_OVER_GFX
	.db GFXH_QUIT_GFX
	.dw langGfxHeaderPt_QUIT_GFX
	.db GFXH_DONE
	.dw langGfxHeaderPt_DONE
	.db GFXH_ERROR_TEXT
	.dw langGfxHeaderPt_ERROR_TEXT
	.db GFXH_INVENTORY_SCREEN
	.dw langGfxHeaderPt_INVENTORY_SCREEN
	.db GFXH_DUNGEON_1_BLURB
	.dw langGfxHeaderPt_DUNGEON_1_BLURB
	.db GFXH_DUNGEON_2_BLURB
	.dw langGfxHeaderPt_DUNGEON_2_BLURB
	.db GFXH_DUNGEON_3_BLURB
	.dw langGfxHeaderPt_DUNGEON_3_BLURB
	.db GFXH_DUNGEON_4_BLURB
	.dw langGfxHeaderPt_DUNGEON_4_BLURB
	.db GFXH_DUNGEON_5_BLURB
	.dw langGfxHeaderPt_DUNGEON_5_BLURB
	.db GFXH_DUNGEON_6_BLURB
	.dw langGfxHeaderPt_DUNGEON_6_BLURB
	.db GFXH_DUNGEON_7_BLURB
	.dw langGfxHeaderPt_DUNGEON_7_BLURB
	.db GFXH_DUNGEON_8_BLURB
	.dw langGfxHeaderPt_DUNGEON_8_BLURB
	.db GFXH_DUNGEON_B_BLURB
	.dw langGfxHeaderPt_DUNGEON_B_BLURB
	.db GFXH_DUNGEON_9_BLURB
	.dw langGfxHeaderPt_DUNGEON_9_BLURB
	.db $00
langGfxHeaderPt_FILE_MENU_WITH_MESSAGE_SPEED:
	m_GfxHeader map_file_menu_message_speed, w4TileMap+$240
	m_GfxHeader flg_file_menu_message_speed, w4AttributeMap+$240
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_pt, $9200
	m_GfxHeader gfx_pickafile_2_pt, $8801
	m_GfxHeader gfx_copy_pt, $8a01
	m_GfxHeader gfx_erase_pt, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderPt_FILE_MENU:
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_pt, $9200
	m_GfxHeader gfx_pickafile_2_pt, $8801
	m_GfxHeader gfx_copy_pt, $8a01
	m_GfxHeader gfx_erase_pt, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderPt_FILE_MENU_COPY:
	m_GfxHeader gfx_copywhatwhere_pt, $8801
	m_GfxHeader gfx_quit_2_pt, $8a01
	m_GfxHeader gfx_copy_pt, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_copy, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_copy, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderPt_FILE_MENU_ERASE:
	m_GfxHeader gfx_pickafile_pt, $8801
	m_GfxHeader gfx_quit_2_pt, $8a01
	m_GfxHeader gfx_erase_pt, $8aa1
	m_GfxHeaderEnd
langGfxHeaderPt_NAME_ENTRY:
	m_GfxHeader gfx_name_pt, $8801
	m_GfxHeader map_name_entry_top, w4TileMap
	m_GfxHeader flg_name_entry_top, w4AttributeMap
	m_GfxHeader map_name_entry_middle, w4TileMap+$0a0
	m_GfxHeader flg_name_entry_middle, w4AttributeMap+$0a0
	m_GfxHeader map_name_entry_bottom, w4TileMap+$1e0
	m_GfxHeader flg_name_entry_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderPt_NEW_FILE_OPTIONS:
	m_GfxHeader gfx_newfilescreen_pt, $8801
	m_GfxHeaderEnd
langGfxHeaderPt_SAVE_MENU_GFX:
	m_GfxHeader gfx_savescreen_pt, $8801
	m_GfxHeaderEnd
langGfxHeaderPt_GAME_OVER_GFX:
	m_GfxHeader gfx_gameover_pt, $8801
	m_GfxHeaderEnd
langGfxHeaderPt_QUIT_GFX:
	m_GfxHeader gfx_quit_pt, $8a01
	m_GfxHeaderEnd
langGfxHeaderPt_DONE:
	m_GfxHeader gfx_done_pt, $8801
	m_GfxHeaderEnd
langGfxHeaderPt_ERROR_TEXT:
	m_GfxHeader gfx_error_pt, $8801
	m_GfxHeaderEnd
langGfxHeaderPt_INVENTORY_SCREEN:
	m_GfxHeader gfx_inventory_hud_1, $8000
	m_GfxHeader spr_present_past_symbols, $8300
	m_GfxHeader spr_quest_items_5, $8400
	m_GfxHeader spr_map_compass_keys_bookofseals, $8600
	m_GfxHeader gfx_save_pt, $8600
	m_GfxHeader gfx_blank, $8800
	m_GfxHeader gfx_rings, $8a00
	m_GfxHeader gfx_inventory_hud_2, $8e00
	m_GfxHeader spr_item_icons_1_spr, $8001
	m_GfxHeader spr_item_icons_2, $8201
	m_GfxHeader spr_item_icons_3, $8401
	m_GfxHeader spr_essences, $8601
	m_GfxHeader spr_quest_items_1, $8801
	m_GfxHeader spr_quest_items_2, $8a01
	m_GfxHeader spr_quest_items_3, $8c01
	m_GfxHeader spr_quest_items_4, $8e01
	m_GfxHeader map_inventory_textbar, w4TileMap+$1e0
	m_GfxHeader flg_inventory_textbar, w4AttributeMap+$1e0
	m_GfxHeader map_inventory_screen_1, w4TileMap+$040
	m_GfxHeader flg_inventory_screen_1, w4AttributeMap+$040
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_1_BLURB:
	m_GfxHeader gfx_blurb_d1_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_2_BLURB:
	m_GfxHeader gfx_blurb_d2_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_3_BLURB:
	m_GfxHeader gfx_blurb_d3_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_4_BLURB:
	m_GfxHeader gfx_blurb_d4_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_5_BLURB:
	m_GfxHeader gfx_blurb_d5_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_6_BLURB:
	m_GfxHeader gfx_blurb_d6_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_7_BLURB:
	m_GfxHeader gfx_blurb_d7_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_8_BLURB:
	m_GfxHeader gfx_blurb_d8_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_B_BLURB:
	m_GfxHeader gfx_blurb_terrier_pt, $8c00
	m_GfxHeaderEnd
langGfxHeaderPt_DUNGEON_9_BLURB:
	m_GfxHeader gfx_blurb_fosse_pt, $8c00
	m_GfxHeaderEnd

; Deutsch
langGfxHeadersDe:
	.db GFXH_FILE_MENU_WITH_MESSAGE_SPEED
	.dw langGfxHeaderDe_FILE_MENU_WITH_MESSAGE_SPEED
	.db GFXH_FILE_MENU
	.dw langGfxHeaderDe_FILE_MENU
	.db GFXH_FILE_MENU_COPY
	.dw langGfxHeaderDe_FILE_MENU_COPY
	.db GFXH_FILE_MENU_ERASE
	.dw langGfxHeaderDe_FILE_MENU_ERASE
	.db GFXH_NAME_ENTRY
	.dw langGfxHeaderDe_NAME_ENTRY
	.db GFXH_NEW_FILE_OPTIONS
	.dw langGfxHeaderDe_NEW_FILE_OPTIONS
	.db GFXH_SAVE_MENU_GFX
	.dw langGfxHeaderDe_SAVE_MENU_GFX
	.db GFXH_GAME_OVER_GFX
	.dw langGfxHeaderDe_GAME_OVER_GFX
	.db GFXH_QUIT_GFX
	.dw langGfxHeaderDe_QUIT_GFX
	.db GFXH_DONE
	.dw langGfxHeaderDe_DONE
	.db GFXH_ERROR_TEXT
	.dw langGfxHeaderDe_ERROR_TEXT
	.db GFXH_INVENTORY_SCREEN
	.dw langGfxHeaderDe_INVENTORY_SCREEN
	.db GFXH_DUNGEON_1_BLURB
	.dw langGfxHeaderDe_DUNGEON_1_BLURB
	.db GFXH_DUNGEON_2_BLURB
	.dw langGfxHeaderDe_DUNGEON_2_BLURB
	.db GFXH_DUNGEON_3_BLURB
	.dw langGfxHeaderDe_DUNGEON_3_BLURB
	.db GFXH_DUNGEON_4_BLURB
	.dw langGfxHeaderDe_DUNGEON_4_BLURB
	.db GFXH_DUNGEON_5_BLURB
	.dw langGfxHeaderDe_DUNGEON_5_BLURB
	.db GFXH_DUNGEON_6_BLURB
	.dw langGfxHeaderDe_DUNGEON_6_BLURB
	.db GFXH_DUNGEON_7_BLURB
	.dw langGfxHeaderDe_DUNGEON_7_BLURB
	.db GFXH_DUNGEON_8_BLURB
	.dw langGfxHeaderDe_DUNGEON_8_BLURB
	.db GFXH_DUNGEON_B_BLURB
	.dw langGfxHeaderDe_DUNGEON_B_BLURB
	.db GFXH_DUNGEON_9_BLURB
	.dw langGfxHeaderDe_DUNGEON_9_BLURB
	.db $00
langGfxHeaderDe_FILE_MENU_WITH_MESSAGE_SPEED:
	m_GfxHeader map_file_menu_message_speed, w4TileMap+$240
	m_GfxHeader flg_file_menu_message_speed, w4AttributeMap+$240
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_de, $9200
	m_GfxHeader gfx_pickafile_2_de, $8801
	m_GfxHeader gfx_copy_de, $8a01
	m_GfxHeader gfx_erase_de, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderDe_FILE_MENU:
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_de, $9200
	m_GfxHeader gfx_pickafile_2_de, $8801
	m_GfxHeader gfx_copy_de, $8a01
	m_GfxHeader gfx_erase_de, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderDe_FILE_MENU_COPY:
	m_GfxHeader gfx_copywhatwhere_de, $8801
	m_GfxHeader gfx_quit_2_de, $8a01
	m_GfxHeader gfx_copy_de, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_copy, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_copy, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderDe_FILE_MENU_ERASE:
	m_GfxHeader gfx_pickafile_de, $8801
	m_GfxHeader gfx_quit_2_de, $8a01
	m_GfxHeader gfx_erase_de, $8aa1
	m_GfxHeaderEnd
langGfxHeaderDe_NAME_ENTRY:
	m_GfxHeader gfx_name_de, $8801
	m_GfxHeader map_name_entry_top, w4TileMap
	m_GfxHeader flg_name_entry_top, w4AttributeMap
	m_GfxHeader map_name_entry_middle, w4TileMap+$0a0
	m_GfxHeader flg_name_entry_middle, w4AttributeMap+$0a0
	m_GfxHeader map_name_entry_bottom, w4TileMap+$1e0
	m_GfxHeader flg_name_entry_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderDe_NEW_FILE_OPTIONS:
	m_GfxHeader gfx_newfilescreen_de, $8801
	m_GfxHeaderEnd
langGfxHeaderDe_SAVE_MENU_GFX:
	m_GfxHeader gfx_savescreen_de, $8801
	m_GfxHeaderEnd
langGfxHeaderDe_GAME_OVER_GFX:
	m_GfxHeader gfx_gameover_de, $8801
	m_GfxHeaderEnd
langGfxHeaderDe_QUIT_GFX:
	m_GfxHeader gfx_quit_de, $8a01
	m_GfxHeaderEnd
langGfxHeaderDe_DONE:
	m_GfxHeader gfx_done_de, $8801
	m_GfxHeaderEnd
langGfxHeaderDe_ERROR_TEXT:
	m_GfxHeader gfx_error_de, $8801
	m_GfxHeaderEnd
langGfxHeaderDe_INVENTORY_SCREEN:
	m_GfxHeader gfx_inventory_hud_1, $8000
	m_GfxHeader spr_present_past_symbols, $8300
	m_GfxHeader spr_quest_items_5, $8400
	m_GfxHeader spr_map_compass_keys_bookofseals, $8600
	m_GfxHeader gfx_save_de, $8600
	m_GfxHeader gfx_blank, $8800
	m_GfxHeader gfx_rings, $8a00
	m_GfxHeader gfx_inventory_hud_2, $8e00
	m_GfxHeader spr_item_icons_1_spr, $8001
	m_GfxHeader spr_item_icons_2, $8201
	m_GfxHeader spr_item_icons_3, $8401
	m_GfxHeader spr_essences, $8601
	m_GfxHeader spr_quest_items_1, $8801
	m_GfxHeader spr_quest_items_2, $8a01
	m_GfxHeader spr_quest_items_3, $8c01
	m_GfxHeader spr_quest_items_4, $8e01
	m_GfxHeader map_inventory_textbar, w4TileMap+$1e0
	m_GfxHeader flg_inventory_textbar, w4AttributeMap+$1e0
	m_GfxHeader map_inventory_screen_1, w4TileMap+$040
	m_GfxHeader flg_inventory_screen_1, w4AttributeMap+$040
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_1_BLURB:
	m_GfxHeader gfx_blurb_d1_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_2_BLURB:
	m_GfxHeader gfx_blurb_d2_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_3_BLURB:
	m_GfxHeader gfx_blurb_d3_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_4_BLURB:
	m_GfxHeader gfx_blurb_d4_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_5_BLURB:
	m_GfxHeader gfx_blurb_d5_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_6_BLURB:
	m_GfxHeader gfx_blurb_d6_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_7_BLURB:
	m_GfxHeader gfx_blurb_d7_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_8_BLURB:
	m_GfxHeader gfx_blurb_d8_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_B_BLURB:
	m_GfxHeader gfx_blurb_terrier_de, $8c00
	m_GfxHeaderEnd
langGfxHeaderDe_DUNGEON_9_BLURB:
	m_GfxHeader gfx_blurb_fosse_de, $8c00
	m_GfxHeaderEnd

; Español
langGfxHeadersEs:
	.db GFXH_FILE_MENU_WITH_MESSAGE_SPEED
	.dw langGfxHeaderEs_FILE_MENU_WITH_MESSAGE_SPEED
	.db GFXH_FILE_MENU
	.dw langGfxHeaderEs_FILE_MENU
	.db GFXH_FILE_MENU_COPY
	.dw langGfxHeaderEs_FILE_MENU_COPY
	.db GFXH_FILE_MENU_ERASE
	.dw langGfxHeaderEs_FILE_MENU_ERASE
	.db GFXH_NAME_ENTRY
	.dw langGfxHeaderEs_NAME_ENTRY
	.db GFXH_NEW_FILE_OPTIONS
	.dw langGfxHeaderEs_NEW_FILE_OPTIONS
	.db GFXH_SAVE_MENU_GFX
	.dw langGfxHeaderEs_SAVE_MENU_GFX
	.db GFXH_GAME_OVER_GFX
	.dw langGfxHeaderEs_GAME_OVER_GFX
	.db GFXH_QUIT_GFX
	.dw langGfxHeaderEs_QUIT_GFX
	.db GFXH_DONE
	.dw langGfxHeaderEs_DONE
	.db GFXH_ERROR_TEXT
	.dw langGfxHeaderEs_ERROR_TEXT
	.db GFXH_INVENTORY_SCREEN
	.dw langGfxHeaderEs_INVENTORY_SCREEN
	.db GFXH_DUNGEON_1_BLURB
	.dw langGfxHeaderEs_DUNGEON_1_BLURB
	.db GFXH_DUNGEON_2_BLURB
	.dw langGfxHeaderEs_DUNGEON_2_BLURB
	.db GFXH_DUNGEON_3_BLURB
	.dw langGfxHeaderEs_DUNGEON_3_BLURB
	.db GFXH_DUNGEON_4_BLURB
	.dw langGfxHeaderEs_DUNGEON_4_BLURB
	.db GFXH_DUNGEON_5_BLURB
	.dw langGfxHeaderEs_DUNGEON_5_BLURB
	.db GFXH_DUNGEON_6_BLURB
	.dw langGfxHeaderEs_DUNGEON_6_BLURB
	.db GFXH_DUNGEON_7_BLURB
	.dw langGfxHeaderEs_DUNGEON_7_BLURB
	.db GFXH_DUNGEON_8_BLURB
	.dw langGfxHeaderEs_DUNGEON_8_BLURB
	.db GFXH_DUNGEON_B_BLURB
	.dw langGfxHeaderEs_DUNGEON_B_BLURB
	.db GFXH_DUNGEON_9_BLURB
	.dw langGfxHeaderEs_DUNGEON_9_BLURB
	.db $00
langGfxHeaderEs_FILE_MENU_WITH_MESSAGE_SPEED:
	m_GfxHeader map_file_menu_message_speed, w4TileMap+$240
	m_GfxHeader flg_file_menu_message_speed, w4AttributeMap+$240
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_es, $9200
	m_GfxHeader gfx_pickafile_2_es, $8801
	m_GfxHeader gfx_copy_es, $8a01
	m_GfxHeader gfx_erase_es, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderEs_FILE_MENU:
	m_GfxHeader spr_din_1, $8001, $06
	m_GfxHeader spr_nayru_1, $8061, $04
	m_GfxHeader gfx_messagespeed_es, $9200
	m_GfxHeader gfx_pickafile_2_es, $8801
	m_GfxHeader gfx_copy_es, $8a01
	m_GfxHeader gfx_erase_es, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_middle, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_middle, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderEs_FILE_MENU_COPY:
	m_GfxHeader gfx_copywhatwhere_es, $8801
	m_GfxHeader gfx_quit_2_es, $8a01
	m_GfxHeader gfx_copy_es, $8aa1
	m_GfxHeader map_file_menu_top, w4TileMap
	m_GfxHeader flg_file_menu_top, w4AttributeMap
	m_GfxHeader map_file_menu_copy, w4TileMap+$0a0
	m_GfxHeader flg_file_menu_copy, w4AttributeMap+$0a0
	m_GfxHeader map_file_menu_bottom, w4TileMap+$1e0
	m_GfxHeader flg_file_menu_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderEs_FILE_MENU_ERASE:
	m_GfxHeader gfx_pickafile_es, $8801
	m_GfxHeader gfx_quit_2_es, $8a01
	m_GfxHeader gfx_erase_es, $8aa1
	m_GfxHeaderEnd
langGfxHeaderEs_NAME_ENTRY:
	m_GfxHeader gfx_name_es, $8801
	m_GfxHeader map_name_entry_top, w4TileMap
	m_GfxHeader flg_name_entry_top, w4AttributeMap
	m_GfxHeader map_name_entry_middle, w4TileMap+$0a0
	m_GfxHeader flg_name_entry_middle, w4AttributeMap+$0a0
	m_GfxHeader map_name_entry_bottom, w4TileMap+$1e0
	m_GfxHeader flg_name_entry_bottom, w4AttributeMap+$1e0
	m_GfxHeaderEnd
langGfxHeaderEs_NEW_FILE_OPTIONS:
	m_GfxHeader gfx_newfilescreen_es, $8801
	m_GfxHeaderEnd
langGfxHeaderEs_SAVE_MENU_GFX:
	m_GfxHeader gfx_savescreen_es, $8801
	m_GfxHeaderEnd
langGfxHeaderEs_GAME_OVER_GFX:
	m_GfxHeader gfx_gameover_es, $8801
	m_GfxHeaderEnd
langGfxHeaderEs_QUIT_GFX:
	m_GfxHeader gfx_quit_es, $8a01
	m_GfxHeaderEnd
langGfxHeaderEs_DONE:
	m_GfxHeader gfx_done_es, $8801
	m_GfxHeaderEnd
langGfxHeaderEs_ERROR_TEXT:
	m_GfxHeader gfx_error_es, $8801
	m_GfxHeaderEnd
langGfxHeaderEs_INVENTORY_SCREEN:
	m_GfxHeader gfx_inventory_hud_1, $8000
	m_GfxHeader spr_present_past_symbols, $8300
	m_GfxHeader spr_quest_items_5, $8400
	m_GfxHeader spr_map_compass_keys_bookofseals, $8600
	m_GfxHeader gfx_save_es, $8600
	m_GfxHeader gfx_blank, $8800
	m_GfxHeader gfx_rings, $8a00
	m_GfxHeader gfx_inventory_hud_2, $8e00
	m_GfxHeader spr_item_icons_1_spr, $8001
	m_GfxHeader spr_item_icons_2, $8201
	m_GfxHeader spr_item_icons_3, $8401
	m_GfxHeader spr_essences, $8601
	m_GfxHeader spr_quest_items_1, $8801
	m_GfxHeader spr_quest_items_2, $8a01
	m_GfxHeader spr_quest_items_3, $8c01
	m_GfxHeader spr_quest_items_4, $8e01
	m_GfxHeader map_inventory_textbar, w4TileMap+$1e0
	m_GfxHeader flg_inventory_textbar, w4AttributeMap+$1e0
	m_GfxHeader map_inventory_screen_1, w4TileMap+$040
	m_GfxHeader flg_inventory_screen_1, w4AttributeMap+$040
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_1_BLURB:
	m_GfxHeader gfx_blurb_d1_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_2_BLURB:
	m_GfxHeader gfx_blurb_d2_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_3_BLURB:
	m_GfxHeader gfx_blurb_d3_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_4_BLURB:
	m_GfxHeader gfx_blurb_d4_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_5_BLURB:
	m_GfxHeader gfx_blurb_d5_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_6_BLURB:
	m_GfxHeader gfx_blurb_d6_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_7_BLURB:
	m_GfxHeader gfx_blurb_d7_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_8_BLURB:
	m_GfxHeader gfx_blurb_d8_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_B_BLURB:
	m_GfxHeader gfx_blurb_terrier_es, $8c00
	m_GfxHeaderEnd
langGfxHeaderEs_DUNGEON_9_BLURB:
	m_GfxHeader gfx_blurb_fosse_es, $8c00
	m_GfxHeaderEnd
