; Basic assembly project demonstrating simple addition and subtraction

section .data
    num1 db 15        ; First number (15)
    num2 db 5         ; Second number (5)
    addition_result db 0  ; Result of addition
    subtraction_result db 0  ; Result of subtraction

section .text
    global _start

_start:
    ; Addition: num1 + num2
    mov al, [num1]    ; Load num1 into AL register
    add al, [num2]    ; Add num2 to AL
    mov [addition_result], al  ; Store result into addition_result

    ; Subtraction: num1 - num2
    mov al, [num1]    ; Load num1 into AL register
    sub al, [num2]    ; Subtract num2 from AL
    mov [subtraction_result], al  ; Store result into subtraction_result

    ; Exit program (Linux system call)
    mov eax, 1         ; sys_exit system call number
    xor ebx, ebx       ; Return code 0
    int 0x80           ; Interrupt to make the system call
