%include "asm_io.inc"
;
; initialized data is put in the .data segment
;
segment .data
;
; These labels refer to strings used for output
;
prompt1 db    "Enter a number: ", 0       ; don't forget nul terminator
prompt2 db    "Enter another number: ", 0
answermsg1 db    "You entered ", 0
answermsg2 db    " and ", 0
answermsg3 db    ", the sum of these is ", 0

;
; uninitialized data is put in the .bss segment
;
segment .bss
;
; These labels refer to double words used to store the inputs
;
input1  resd 1
input2  resd 1 

;
; code is put in the .text segment
;
segment .text
        global  _asm_main
_asm_main:
        enter   0,0               ; setup routine
        pusha

        mov     eax, prompt1      ; print out prompt1
        call    print_string
        call    read_int          ; read integer
        mov     [input1], eax     ; store into input1

        mov     eax, prompt2      ; print out prompt2
        call    print_string
	call    read_int          ; read integer
        mov     [input2], eax     ; store into input2
;
; next print out result message as series of steps
;
        mov     eax, answermsg1
        call    print_string      ; print out answermsg1
        mov     eax, [input1]     
        call    print_int         ; print out input1

        mov     eax, answermsg2
        call    print_string      ; print out answermsg2
        mov     eax, [input2]     
        call    print_int         ; print out input2

        mov     eax, answermsg3
        call    print_string      ; print out answermsg3
        mov     eax, [input1]     ; move value of input1 to the register
        and     eax, [input2]     ; conjunct the value of input2 with the value of input1
        call    print_int         ; print out the sum of input1 and input2
        call    print_nl          ; print new-line

        popa
        mov     eax, 0            ; return back to C
        leave                     
        ret


