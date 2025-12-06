; Basic assembly project demonstrating multiplication and division

section .data
    num1 db 6         ; First number (6)
    num2 db 3         ; Second number (3)
    multiplication_result db 0  ; Result of multiplication
    division_result db 0  ; Result of division

section .text
    global _start

_start:
    ; Multiplication: num1 * num2
    mov al, [num1]    ; Load num1 into AL register
    imul al, [num2]   ; Multiply AL by num2
    mov [multiplication_result], al  ; Store result into multiplication_result

    ; Division: num1 / num2
    mov al, [num1]    ; Load num1 into AL register
    xor ah, ah        ; Clear AH register to prepare for division
    div byte [num2]   ; Divide AL by num2, result in AL
    mov [division_result], al  ; Store result into division_result

    ; Exit program (Linux system call)
    mov eax, 1         ; sys_exit system call number
    xor ebx, ebx       ; Return code 0
    int 0x80           ; Interrupt to make the system call
