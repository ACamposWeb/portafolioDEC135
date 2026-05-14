section .data
	msg db "Hola Mundo", 10
	len equ $ - msg

section .text
	global _start

_start:
	mov rax, 1		;syscall write
	mov rdi, 1 		;stdout
	mov rsi, msg		; mensaje
	mov rdx, len		;longitud
	syscall

	mov rax, 60		; syscall exit
	xor rdi, rdi
	syscall
