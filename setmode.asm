; =============================================================================
; setmode.asm
; Custom C64 start screen mode setup
;
; 6502 assembly source for the Commodore 64.
; Initializes VIC-II display mode, colors, and screen memory layout.
;
; Assembler: ca65 / cc65 compatible
; Author: GitHub Copilot
; Created: 2026-05-02
;
; Usage:
;   - Assemble with ca65/cc65
;   - Link into a C64 executable or ROM image
;
; Notes:
;   - Adjust ORG and addresses to match your target load location.
;
; =============================================================================

.cpu 6502

; BASIC loader header at $0801
.org $0801
    .word $080C         ; next BASIC line pointer
    .word 10            ; BASIC line number
    .byte $9E           ; SYS token
    .byte $20           ; space
    .byte $32, $30, $36, $34 ; "2064" to call $0810
    .byte 0             ; end of BASIC line
    .byte 0, 0, 0, 0    ; end of program marker + pad to $0810

.org $0810

; ---------------------------------------------------------------------------
; C64 VIC-II graphics mode setup
; - 40x25 text/bitmap layout
; - screen memory at $0400
; - character ROM page at $1000
; - bitmap memory page at $2000
; ---------------------------------------------------------------------------

VIC_BASE   = $D000
VIC_CTRL1  = VIC_BASE + $11
VIC_CTRL2  = VIC_BASE + $16
VIC_MEM    = VIC_BASE + $18
VIC_BORDER = VIC_BASE + $20
VIC_BG     = VIC_BASE + $21

SCREEN_MEM = $0400
COLOR_RAM  = $D800

; mode values
BITMAP_MODE = %00010000    ; D011 bit 4 = 1 enables bitmap mode
TEXT_ROWS   = %00001000    ; D016 bit 3 = 1 selects 25 rows
MEM_SETUP   = %00001100    ; char page 4 + screen page 1

    .segment "STARTUP"
start:
    sei
    cld

    ; Set video memory pointers and enable bitmap mode
    lda #BITMAP_MODE
    sta VIC_CTRL1

    lda #TEXT_ROWS
    sta VIC_CTRL2

    lda #MEM_SETUP
    sta VIC_MEM

    ; Set border and background colors
    lda #$06          ; blue border
    sta VIC_BORDER

    lda #$00          ; black background
    sta VIC_BG

    ; Return control to BASIC or caller
    rts


