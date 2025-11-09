DATA SEGMENT
    STR1 DB 'REVERSE'
    STR2 DB 8DUP(0)
    LEN EQU $-STR1
    DATA ENDS
CODE SEGMENT
    ASSUME CS:CODE,DS:DATA
    START: MOV AX,DATA
    MOV DS,AX   
    MOV ES,AX
    
    LEA SI,STR1
    ADD SI,LEN-1
    LEA DI,STR2
    MOV CX,LEN
    
OP:
    MOV AL,[SI]
    MOV [DI],AL
    DEC SI
    INC DI
    LOOP OP
       
    MOV BYTE PTR [DI],'$'
    LEA DX, STR2
    MOV AH, 09H
    INT 21H
 
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START