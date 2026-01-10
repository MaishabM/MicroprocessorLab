DATA SEGMENT
    C DW 0002H  ; Y=5C/D+6D-7C = 18 (dec) = 12 (hex)
    D DW 0005H
    RES DW ? 
    TEMP DW ?
    TEMP2 DW ?
    TEMP3 DW ?
    DATA ENDS
CODE SEGMENT
    ASSUME CS:CODE,DS:DATA
    START: MOV AX,DATA
    MOV DS,AX
         
    XOR DX,DX
    MOV AX,05H
    MUL C
    MOV BX,D
    DIV BX
    MOV TEMP,AX  ; 5C/D
    
    MOV AX,06H
    MUL D
    MOV TEMP2,AX ; 6D
    
    MOV AX,07H
    MUL C
    MOV TEMP3,AX  ; 7C
    
    MOV AX,TEMP
    ADD AX,TEMP2
    SUB AX,TEMP3
    MOV RES,AX
    
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START