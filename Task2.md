# Task 2: Functions and Recursion

## Objective

Analyze the performance difference between a function-based counter and a recursive counter using NASM x86 Assembly.

---

# Function-Based Counter

The function-based version creates a function named `count`.

The function:
- Receives an integer argument.
- Generates numbers from 1 to 20000.
- Uses iteration to count.
- Measures execution time.

## Compile

```bash
nasm -f elf32 counter_fun.asm -o counter_fun.o

ld -m elf_i386 counter_fun.o -o counter_fun
# Task 2: Functions and Recursion

## NASM x86 Assembly Code

---

# Function-Based Counter (`counter_fun.asm`)

```asm
; Function-Based Counter
; Generates numbers from 1 to 20000 using a function

section .data
    newline db 10

section .bss
    number resb 10


section .text
    global _start


_start:

    mov eax, 20000        ; pass argument to count function
    push eax
    call count
    add esp, 4


    ; exit program
    mov eax, 1
    mov ebx, 0
    int 0x80



;--------------------------------
; count(int number)
;--------------------------------

count:

    push ebp
    mov ebp, esp

    mov ecx, [ebp+8]      ; counter limit
    mov esi, 1            ; starting number


counter_loop:

    push ecx

    mov eax, esi
    call print_number

    pop ecx

    inc esi

    loop counter_loop


    mov esp, ebp
    pop ebp
    ret



;--------------------------------
; Print integer
;--------------------------------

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

    test eax, eax
    jnz convert



display:

    mov eax, 4
    mov ebx, 1
    mov ecx, edi
    mov edx, number+10
    sub edx, edi
    int 0x80


    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80


    ret
```

---

# Recursive Counter (`counter_rec.asm`)

```asm
; Recursive Counter
; Generates numbers from 1 to 20000 using recursion

section .data
    newline db 10


section .bss
    number resb 10



section .text
    global _start



_start:

    push dword 20000
    call count
    add esp, 4


    ; exit program
    mov eax, 1
    mov ebx, 0
    int 0x80



;--------------------------------
; Recursive count function
;--------------------------------

count:

    push ebp
    mov ebp, esp


    mov eax, [ebp+8]


    cmp eax, 0
    je finish



    dec eax

    push eax
    call count
    add esp, 4



    mov eax, [ebp+8]

    call print_number



finish:

    mov esp, ebp
    pop ebp

    ret



;--------------------------------
; Print integer
;--------------------------------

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


    test eax, eax
    jnz convert



display:

    mov eax, 4
    mov ebx, 1
    mov ecx, edi
    mov edx, number+10
    sub edx, edi
    int 0x80


    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80


    ret
```

---

# Compile Commands

## Function Version

```bash
nasm -f elf32 counter_fun.asm -o counter_fun.o

ld -m elf_i386 counter_fun.o -o counter_fun
```

## Recursive Version

```bash
nasm -f elf32 counter_rec.asm -o counter_rec.o

ld -m elf_i386 counter_rec.o -o counter_rec
```

---

# Execution Commands

## Function Counter

```bash
(time ./counter_fun > counter_fun.txt) 2>> counter_fun.txt
```

## Recursive Counter

```bash
(time ./counter_rec > counter_rec.txt) 2>> counter_rec.txt
```

---

# Performance Discussion

The function-based counter is more efficient because it uses iteration and does not create multiple stack frames. The recursive counter repeatedly calls itself, which increases stack usage and creates additional function call overhead.

Therefore, the function-based approach generally executes faster and requires less memory compared to the recursive approach.
