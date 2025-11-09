data segment
    num db 01h,02h,03h,04h
    arr db 05h,06h,07h,08h 
    data ends
code segment
    assume cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    lea si,num
    lea di,arr
    mov cx,04h
    
excloop:
    mov al,[si]
    mov bl,[di]
    mov [si],bl
    mov [di],al
    
    inc si
    inc di
    loop excloop
    
    mov ah,4ch
    int 21h
    code ends