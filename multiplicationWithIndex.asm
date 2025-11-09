DATA SEGMENT
    NUM DW 1234H, 1234H
    PROD DW 2DUP(0)
    DATA ENDS 

CODE SEGMENT
    ASSUME CS:CODE, DS:DATA
    START:
    MOV AX,DATA
    MOV DS,AX
    
    LEA SI,NUM      ;index is SI
    MOV AX,[SI]
    MOV BX,[SI+2]
    MUL BX
    
    MOV PROD,AX
    MOV PROD+2,DX
    
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START