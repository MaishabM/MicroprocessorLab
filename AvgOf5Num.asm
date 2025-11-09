DATA SEGMENT
    NUM DW 01H,02H,03H,04H,05H
    AVG DW 2 DUP(0)
    SUM DW ?
    DATA ENDS
CODE SEGMENT
    ASSUME CS:CODE,DS:DATA
    START: MOV AX,DATA
    MOV DS,AX
    
    LEA SI,NUM
    MOV AX,0H 
    MOV CX,05H
SUMLOOP:
    ADD AX,[SI]
    INC SI
    INC SI
    LOOP SUMLOOP
                
    MOV SUM,AX
    
    MOV BX,05H
    XOR DX,DX
    DIV BX
    
    MOV AVG,AX
    MOV AVG+2,DX
    
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START