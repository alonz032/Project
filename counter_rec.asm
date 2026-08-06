; Recursive Counter
; Generates counter 1 to 20000 recursively


section .data
    newline db 10


section .bss
    number resb 10



section .text
    global _start



_start:

    push dword 20000
    call count
    add esp,4


    mov eax,1
    mov ebx,0
    int 0x80




; --------------------------
; recursive count
; --------------------------

count:

    push ebp
    mov ebp,esp


    mov eax,[ebp+8]


    cmp eax,0
    je finish



    dec eax

    push eax
    call count
    add esp,4



    mov eax,[ebp+8]

    call print_number



finish:

    mov esp,ebp
    pop ebp
    ret





; --------------------------
; print number
; --------------------------

print_number:

    mov edi,number+9
    mov byte [edi],0


convert:

    xor edx,edx
    mov ebx,10
    div ebx

    add dl,'0'
    dec edi
    mov [edi],dl

    test eax,eax
    jnz convert



print:

    mov eax,4
    mov ebx,1
    mov ecx,edi
    mov edx,number+10
    sub edx,edi
    int 0x80



    mov eax,4
    mov ebx,1
    mov ecx,newline
    mov edx,1
    int 0x80


    ret
