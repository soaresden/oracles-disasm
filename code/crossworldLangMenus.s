; FR: settings chosen in the game. Same place in both games: bank 0 calls it.
.ifdef CART_MBC3
.BANK $07 SLOT 1
.ORG $3400
.else
.BANK $36 SLOT 1
.ORG 0
.endif
 m_section_force "FR_Settings" NAMESPACE frSettings
	.include "code/crossworldSettings.s"
.ends

; FR: menus whose lists are written in the rom's language (Farore's secret list, secrets
; tracker, completion menu): one bank per language, with the same code. Each bank begins
; with a jump to the menu. The 2 MiB rom has only one language: see FR_Titlescreen (Ages)
; and FR_Data (Seasons).

.ifndef CART_MBC3

.BANK $71 SLOT 1
.ORG 0
 m_section_force "FR_Menus_en" NAMESPACE frMenus_en
	jp frRunSecretListMenu
	.include "code/crossworldSecrets.s"
	.include "code/crossworldSecretList.s"
	.include "code/crossworldCompletion.s"
	.include "code/crossworldSecretNames.s"
	.include "code/crossworldCompletionData.s"
.ends

.BANK $72 SLOT 1
.ORG 0
 m_section_force "FR_Menus_fr" NAMESPACE frMenus_fr
	jp frRunSecretListMenu
	.include "code/crossworldSecrets.s"
	.include "code/crossworldSecretList.s"
	.include "code/crossworldCompletion.s"
	.include "lang/fr/crossworldSecretNames.s"
	.include "lang/fr/crossworldCompletionData.s"
.ends

.BANK $73 SLOT 1
.ORG 0
 m_section_force "FR_Menus_de" NAMESPACE frMenus_de
	jp frRunSecretListMenu
	.include "code/crossworldSecrets.s"
	.include "code/crossworldSecretList.s"
	.include "code/crossworldCompletion.s"
	.include "lang/de/crossworldSecretNames.s"
	.include "lang/de/crossworldCompletionData.s"
.ends

.BANK $74 SLOT 1
.ORG 0
 m_section_force "FR_Menus_it" NAMESPACE frMenus_it
	jp frRunSecretListMenu
	.include "code/crossworldSecrets.s"
	.include "code/crossworldSecretList.s"
	.include "code/crossworldCompletion.s"
	.include "lang/it/crossworldSecretNames.s"
	.include "lang/it/crossworldCompletionData.s"
.ends

.BANK $75 SLOT 1
.ORG 0
 m_section_force "FR_Menus_es" NAMESPACE frMenus_es
	jp frRunSecretListMenu
	.include "code/crossworldSecrets.s"
	.include "code/crossworldSecretList.s"
	.include "code/crossworldCompletion.s"
	.include "lang/es/crossworldSecretNames.s"
	.include "lang/es/crossworldCompletionData.s"
.ends

	.include "build/langData.s"
.endif
