data segment
    num dw 05h
    fact dw 0
    data ends
code segment
    assume: cs:code,ds:data
    start: mov ax,data
    mov ds,ax
    
    mov cx,num
proloop: 
    mul cx
    loop proloop
    
    mov fact,ax
    mov ax,4ch
    int 21h
    code ends
end start