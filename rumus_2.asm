org 100h

; ---Input---
int 16h ; -> data key disimpan AL

mov ah, 02h
mov dl, al
int 21h ; output key yang dipencet

sub al, 30h ; -> convert dari text jadi angka
mov bx, ax ; -> simpan sebagai nilai x
mov ah, 0
mov bh, 0

; ---Proses---
mul bx ; -> [ax] * dx => dx:ax
mul bx ; -> [ax] * bx => dx:ax

add ax, 10

; ---Output---
; nilai disimpan di ax
mov bx, 10

mov cx, 0
convertNumber:
mov dx, 0 ; kosongin dx buat divide
div bx ; -> [ax] / 10 => dx:ax (AX itu nilai, DX itu remaindernya)
push dx

inc cx ; cx + 1

cmp ax, 0
je displayNumber

jmp convertNumber 

displayNumber:
    mov ah, 02h
    pop dx
    add dx, 30h
    int 21h
    loop displayNumber

ret