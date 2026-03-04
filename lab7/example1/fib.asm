%include "asm_io.inc"
;
; initialized data is put in the .data segment
;
segment .data
;
; These labels refer to strings used for output
;
prompt       db    "Enter fib position: ", 0 
answermsg    db    "Fib value: ", 0
;
; uninitialized data is put in the .bss segment
;
segment .bss
;
; These labels refer to double words used to store the inputs
;
;
; code is put in the .text segment
;
segment .text
        global  _asm_main
_asm_main:
        enter   0,0               ; setup routine
       
	mov     eax, prompt       ; print out prompt
	call    print_string
	call    read_int          ; read integer

	cmp 	eax, 0
	je 	printResult

	dec 	eax
        push 	eax
	call 	Fib
printResult:
	mov	ebx, eax
	mov     eax, answermsg
        call    print_string

	mov	eax, ebx
	call    print_int
 
        mov     eax, 0            ; return back to C
        leave                     
        ret
Fib:
        mov     eax, [esp + 4]
        cmp     eax, 1
        ja      FibRecursive
        mov     eax, 1 
        jmp     exit
FibRecursive:
        push    ebx 
        dec     eax
        push    eax
        call    Fib

        mov     ebx, eax
        dec     dword [esp] 
        call    Fib

        add     eax, ebx 
        add     esp, 4
        pop     ebx 
exit:
        ret