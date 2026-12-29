; The SRAM bootstrap in bank $41 occupies the lower 8 KiB only.
.ifdef CART_MBC3
.BANK $41 SLOT 1
.ORG $2000
.else
.BANK $5f SLOT 1
.ORG 0
.endif

 m_section_force "FR_TightText"
.ifndef CART_MBC3
frTightShifts:
	.incbin "build/frTightShifts.bin"
.endif
frTightFont:
	.incbin "build/frTightFont.bin"
frTightWidths:
	.incbin "build/frTightWidths.bin"
	.include "code/crossworldTightText.s"
.ends

.ifndef CART_MBC3
	.include "build/textDataTight.s"
.endif
