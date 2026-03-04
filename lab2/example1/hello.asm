%include "asm_io.inc"
;
; initialized data is put in the .data segment
;
segment .data
;
; These labels refer to strings used for output
;
welcomeMsg db         "Hello, world!", 0            ; don't forget nul terminator to set the end of line marker
nameAndGroupMsg db    "Daniil Khudyakov, PS-13", 0

;
; uninitialized data is put in the .bss segment
;
segment .bss
;
; These labels refer to double words used to store the inputs
;
input  resd 1 

;
; code is put in the .text segment
;
segment .text
        global  _asm_main                  ; the entry point to the program for a linker
_asm_main:
        enter   0, 0                       ; setup routine
        pusha                              ; save all ragisters onto the stack, so the program won't override data of the registers

        mov     eax, welcomeMsg            ; put the welcome string in the EAX register
        call    print_string               ; print out hello world from EAX register

        call    print_nl                   ; print new-line

        mov     eax, nameAndGroupMsg       ; print out the name and the group
        call    print_string

        popa
        mov     eax, 0                     ; return back to C
        leave                     
        ret


