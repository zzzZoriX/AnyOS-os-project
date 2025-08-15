[org 0x7c00]
[bits 16]

mov bp, 0x8000
mov sp, bp

mov bx, WELCOME
call print
call print_nl

mov bx, MSG_REAL_MODE
call print
call print_nl

call switch_to_pm

jmp $

%include "boot_print.asm" 
%include "./pm/print_pm.asm"
%include "./pm/gdt.asm"
%include "./pm/switch_pm.asm"

[bits 32]
BEGIN_PM:
    mov ebx, MSG_PM_MODE
    call print_pm
    
    jmp $

WELCOME db 'Welcome to AnyOS!', 0
MSG_REAL_MODE db "Started in 16-bit real mode", 0
MSG_PM_MODE db "Loaded 32-bit protected mode", 0

times 510-($-$$) db 0
dw 0xaa55   