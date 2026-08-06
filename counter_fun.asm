; Function-Based Counter
; Generates counter 1 to 20000 using a function

section .data
    newline db 10

section .bss
    number resb 10


section .text
    global _start


_start:

    mov eax, 20000        ; argument
    push eax
    call count
    add esp, 4


    ; exit
    mov eax, 1
    mov ebx, 0
    int 0x80



; --------------------------
; count(int number)
; --------------------------

count:

    push ebp
    mov ebp, esp

    mov ecx, [ebp+8]      ; counter limit
    mov esi, 1             ; current number


loop:

    push ecx

    mov eax, esi
    call print_number

    pop ecx

    inc esi

    loop loop


    mov esp, ebp
    pop ebp
    ret



; --------------------------
; print number
; --------------------------

print_number:

    mov edi, number+9
    mov byte [edi], 0

convert:

    xor edx, edx
    mov ebx, 10
    div ebx

    add dl, '0'
    dec edi
    mov [edi], dl

    test eax,eax
    jnz convert


print:

    mov eax,4
    mov ebx,1
    mov ecx,edi
    mov edx,number+10
    sub edx,edi
    int 0x80


    ; newline

    mov eax,4
    mov ebx,1
    mov ecx,newline
    mov edx,1
    int 0x80


    ret
