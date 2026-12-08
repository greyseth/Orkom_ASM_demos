org 100h

.data
    prompt db "Input nilai X: $"
    
.code  
    ; f(x) = x^3 + 10
    
    mov ah, 09h
    mov dx, offset prompt
    int 21h
    
    mov ax, 0
    int 16h ; data input disimpan di al
    
    mov ah, 02h
    mov dl, al
    int 21h ; display key yang diinput
    
    sub al, 30h ; convert key dari kode ascii ke angka real
    
    mov ah, 0
    mov bx, ax ; buat copy dari x
    
    mul bx ; [ax] * bx => dx:ax
    mul bx
    
    add ax, 10
    
    ; kita udah tau kalau hasil rumus disimpan di ax (yaitu ah dan al digabung)
    
    call newline
    
    ; output hasil akhir
    mov bx, 10
    mov cx, 0 ; kosongin cx, karena cxbakal dipake untuk tau berapa digit angkanya
    
    convertNumber:
        mov dx, 0
        div bx ; ax => ax / 10 (remainder ada di DL)
        push dx ; nilai dx masuk ke stack
        
        inc cx ; cx + 1
    
    cmp ax, 0
    je outputNumber
    
    jmp convertNumber
    
    outputNumber:        
        pop dx ; ambil angka
        add dx, 30h
        mov ah, 02h
        int 21h
        loop outputNumber ; cx - 1
                            
    newline proc
        push ax
        
        mov ah, 02h
        mov dl, 0dh
        int 21h
        mov dl, 0ah
        int 21h
        
        pop ax
    newline endp
ret




