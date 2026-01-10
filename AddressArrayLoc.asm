;Write an assembly program to add two 8-bit numbers stored at 
;memory locations 0400H and 0401H and store the result in AL.
DATA SEGMENT
    NUM DB 12H,23H
    DATA ENDS
CODE SEGMENT
    ASSUME CS:CODE,DS:DATA
    START: MOV AX,DATA
    MOV DS,AX
    
    MOV SI,0400H
    MOV [SI],12H
    MOV [SI+1],22H
    
    MOV AL,[SI]
    ADD AL,[SI+1]
    
    MOV AH,4CH
    INT 21H
    CODE ENDS
END START