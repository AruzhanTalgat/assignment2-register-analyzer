
section .data

    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    numbers     dq 10, 20, 30, 40, 50

    bit_a       db 0x3C
    bit_b       db 0x0F


section .bss

    register_a      resq 1
    register_b      resq 1
    register_c      resq 1
    register_byte   resb 1
    register_word   resw 1

    direct_result       resq 1
    indirect_result     resq 1
    indexed_result      resq 1
    second_element      resq 1
    third_element       resq 1
    fifth_element       resq 1

    zero_result     resq 1
    carry_result    resw 1
    overflow_result resb 1

    and_result      resb 1
    or_result       resb 1
    xor_result      resb 1
    not_result      resb 1


section .text

global main

main:
    mov rbp, rsp; for correct debugging

    mov rax, [value_a]
    mov [register_a], rax

    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    mov [register_b], rbx
    mov [register_c], rcx
    mov [register_byte], al
    mov [register_word], dx

    mov rax, 0x123456789ABCDEF0

check_original_rax:

    mov al, 0x55

check_after_al:

    mov ax, 0x1122

check_after_ax:

    mov eax, 0xAABBCCDD

check_after_eax:

    mov rax, rbx
    
    
    mov rcx, 100
    mov rdx, 0x1234

    mov rax, [numbers]
    mov [direct_result], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    lea rbx, [numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    lea rbx, [numbers]

    mov rax, [rbx + 8]
    mov [second_element], rax

    mov rax, [rbx + 16]
    mov [third_element], rax

    mov rax, [rbx + 32]
    mov [fifth_element], rax

    mov rax, 25
    sub rax, 25

    mov [zero_result], rax

check_zero_flag:

    mov ax, 3
    sub ax, 5

    mov [carry_result], ax

check_carry_sign_flags:

    mov al, 127
    add al, 1

    mov [overflow_result], al

check_overflow_flag:

    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

    mov al, [bit_a]
    not al
    mov [not_result], al


program_finished:

    ret
