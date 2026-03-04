%include "asm_io.inc"
;
; initialized data is put in the .data segment
;
segment .data
;
; These labels refer to strings used for output
;
prompt       db    "Enter a number: ", 0    ; don't forget nul terminator   
answermsg    db    "The sum is ", 0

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
        pusha

	mov	ebx, 0            ; counter
	mov	ecx, 0    
start:
        mov     eax, prompt       ; print out prompt
        call    print_string
        call    read_int          ; read integer

	cmp     eax, 777
	jz      next              ; jump to "next" lable, if input number equal 777 

	push    eax               ; push input number into the stack
	inc     ebx               ; counter + 1
	jmp     start	          ; jump to "start" lable to read again an input number
next:
	pop	eax               ; sum up all numbers from the stack
	add	ecx, eax
	dec	ebx               ; counter - 1
	cmp  	ebx, 0
	jnz     next              ; jump to "next" lable, if counter doesn't equal 0
	
	mov     eax, answermsg
	call    print_string      ; print out answermsg 	
	mov	eax, ecx
        call    print_int         ; print out the sum of numbers from the stack       
	call    print_nl          ; print new-line

        popa
        mov     eax, 0            ; return back to C
        leave                     
        ret


