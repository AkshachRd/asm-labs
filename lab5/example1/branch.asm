%include "asm_io.inc"
;
; initialized data is put in the .data segment
;
segment .data
;
; These labels refer to strings used for output
;
promptoperation    db    "Enter operation: ", 0    ; don't forget nul terminator
promptnum1         db    "Enter a number: ", 0       
promptnum2         db    "Enter another number: ", 0
answermsg1         db    "You entered ", 0
answermsg2         db    " and ", 0
summsg             db    ", the sum", 0
mulmsg             db    ", the mul", 0
answermsg3         db    " of these is ", 0
undefmsg           db    ", but undefined operation", 0

;
; uninitialized data is put in the .bss segment
;
segment .bss
;
; These labels refer to double words used to store the inputs
;
inputoperation  resd 1
inputnum1       resd 1 
inputnum2       resd 1

;
; code is put in the .text segment
;
segment .text
        global  _asm_main
_asm_main:
        enter   0,0                       ; setup routine
        pusha

        mov     eax, promptoperation      ; print out promptoperation
        call    print_string
        call    read_int                  ; read integer
        mov     [inputoperation], eax     ; store into inputoperation

        mov     eax, promptnum1           ; print out promptnum1
        call    print_string
        call    read_int                  ; read integer
        mov     [inputnum1], eax          ; store into inputnum1

        mov     eax, promptnum2           ; print out promptnum2
        call    print_string
	call    read_int                  ; read integer
        mov     [inputnum2], eax          ; store into inputnum2
;
; next print out result message as series of steps
;
        mov     eax, answermsg1
        call    print_string              ; print out answermsg1
        mov     eax, [inputnum1]     
        call    print_int                 ; print out inputnum1

        mov     eax, answermsg2
        call    print_string              ; print out answermsg2
        mov     eax, [inputnum2]     
        call    print_int                 ; print out inputnum2

	cmp     dword [inputoperation], 1 ; compare the operation number to 1
	jz	sum_block                 ; if equal, then do the sum (jump to "sum_block" lable)
;
; if the operation number doesn't equal 1, then compare the operation number to 2 
;	
	cmp     dword [inputoperation], 2 ; compare the operation number to 2
	jz	mul_block                 ; if equal, then do the mul (jump to "mul_block" lable)
;
; if the operation number doesn't equal 1 and 2, then print undefinedmsg and jump to "next" lable to skip the sum and the mul blocks
;
	mov     eax, undefmsg
        call    print_string              ; print out undefmsg
	jmp 	next                      ; jump to "next" lable
sum_block:
	mov     eax, summsg
        call    print_string              ; print out summsg
	mov     eax, answermsg3
        call    print_string              ; print out answermsg3
        mov     eax, [inputnum1]          ; move value of inputnum1 to the register
        add     eax, [inputnum2]          ; add the value of inputnum2 with the value of inputnum1
        call    print_int                 ; print out the sum of inputnum1 and inputnum2
	jmp     next                      ; jump to "next" lable
mul_block: 
	mov     eax, mulmsg
        call    print_string              ; print out mulmsg 
	mov     eax, answermsg3
        call    print_string              ; print out answermsg3
        mov     eax, [inputnum1]          ; move value of inputnum1 to the register
        imul    dword [inputnum2]         ; multiply the value of inputnum2 by the value of inputnum1
        call    print_int                 ; print out the mul of inputnum1 and inputnum2        
next:
	call    print_nl                  ; print new-line

        popa
        mov     eax, 0                    ; return back to C
        leave                     
        ret


