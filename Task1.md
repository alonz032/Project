# XOR Encryption and Decryption Project

## Description

This program encrypts and decrypts a user-provided message using the XOR logical operator.

The user enters:
- A plaintext message
- A secret key

The program performs:

Encrypted text = Plaintext XOR Key

The program then decrypts:

Decrypted text = Encrypted text XOR Key

The decrypted message should match the original plaintext.

---

## Assembly Code

```asm
; Project: XOR Encryption and Decryption
; NASM Linux x86

SECTION .data

prompt1 db "Enter plaintext: ",0
len1 equ $-prompt1

prompt2 db "Enter key: ",0
len2 equ $-prompt2

outfile db "output.txt",0

plainLabel db "Plain text: "
plainLen equ $-plainLabel

keyLabel db 10,"Key: "
keyLen equ $-keyLabel

encLabel db 10,"Encrypted text: "
encLen equ $-encLabel

decLabel db 10,"Decrypted text: "
decLen equ $-decLabel

newline db 10

SECTION .bss

plaintext resb 100
key resb 100
encrypted resb 100
decrypted resb 100

fd resd 1

SECTION .text
global _start

_start:

;-----------------------
; Ask plaintext
;-----------------------

mov eax,4
mov ebx,1
mov ecx,prompt1
mov edx,len1
int 80h

mov eax,3
mov ebx,0
mov ecx,plaintext
mov edx,100
int 80h

mov esi,eax
dec esi

;-----------------------
; Ask key
;-----------------------

mov eax,4
mov ebx,1
mov ecx,prompt2
mov edx,len2
int 80h

mov eax,3
mov ebx,0
mov ecx,key
mov edx,100
int 80h

;-----------------------
; Encrypt
;-----------------------

mov ecx,0

encrypt_loop:

cmp ecx,esi
jge decrypt_start

mov al,[plaintext+ecx]
xor al,[key+ecx]
mov [encrypted+ecx],al

inc ecx
jmp encrypt_loop

;-----------------------
; Decrypt
;-----------------------

decrypt_start:

mov ecx,0

decrypt_loop:

cmp ecx,esi
jge open_file

mov al,[encrypted+ecx]
xor al,[key+ecx]
mov [decrypted+ecx],al

inc ecx
jmp decrypt_loop

;-----------------------
; Open file
;-----------------------

open_file:

mov eax,5
mov ebx,outfile
mov ecx,577
mov edx,0644
int 80h

mov [fd],eax

; Plain label

mov eax,4
mov ebx,[fd]
mov ecx,plainLabel
mov edx,plainLen
int 80h

mov eax,4
mov ebx,[fd]
mov ecx,plaintext
mov edx,esi
int 80h

; Key label

mov eax,4
mov ebx,[fd]
mov ecx,keyLabel
mov edx,keyLen
int 80h

mov eax,4
mov ebx,[fd]
mov ecx,key
mov edx,esi
int 80h

; Encrypted label

mov eax,4
mov ebx,[fd]
mov ecx,encLabel
mov edx,encLen
int 80h

mov eax,4
mov ebx,[fd]
mov ecx,encrypted
mov edx,esi
int 80h

; Decrypted label

mov eax,4
mov ebx,[fd]
mov ecx,decLabel
mov edx,decLen
int 80h

mov eax,4
mov ebx,[fd]
mov ecx,decrypted
mov edx,esi
int 80h

mov eax,4
mov ebx,[fd]
mov ecx,newline
mov edx,1
int 80h

; Close file

mov eax,6
mov ebx,[fd]
int 80h

; Exit

mov eax,1
xor ebx,ebx
int 80h
