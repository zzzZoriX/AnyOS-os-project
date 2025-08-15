[bits 32]

VIDEO_MEMORY equ 0xb8000
WHITE_ON_BLACK equ 0x0f

print_pm:
    pusha
    mov edx, VIDEO_MEMORY

ppm_loop:
    mov al, [ebx]
    mov ah, WHITE_ON_BLACK

    cmp al, 0
    je ppm_done

    mov [edx], ax
    add ebx, 1
    add edx, 2

    jmp ppm_loop

ppm_done:
    popa
    ret