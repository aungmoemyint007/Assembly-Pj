; Simple program to add two numbers in x86 assembly

section .data
    num1 db 10      ; First number (10)
    num2 db 20      ; Second number (20)
    result db 0     ; To store the result

section .text
    global _start

_start:
    ; Load num1 into AL register
    mov al, [num1]

    ; Add num2 to AL
    add al, [num2]

    ; Store result into result variable
    mov [result], al

    ; Exit program (Linux system call)
    mov eax, 1       ; sys_exit system call number
    xor ebx, ebx     ; Return code 0
    int 0x80         ; Interrupt to make the system call
