; Name: Abdullah Ezzeldin Abdulaziz Yehya
; Student ID: 2025003513
; Section: Section 5
; Question: Q3 Count Even and Odd Numbers

        LXI H, 2500H    ; HL points to array length N
        MOV C, M        ; C = loop counter (N)
        MVI D, 00H      ; D = even count
        MVI E, 00H      ; E = odd count

LOOP:   INX H           ; Move to next array element
        MOV A, M        ; Load element into A
        ANI 01H         ; Isolate least significant bit (0 = even, 1 = odd)
        JNZ IS_ODD      ; Jump if odd
        INR D           ; Increment even count
        JMP NEXT

IS_ODD: INR E           ; Increment odd count

NEXT:   DCR C           ; Decrement remaining element count
        JNZ LOOP        ; Repeat until all N elements are checked

        LXI H, 2600H    ; Store even count at 2600H
        MOV M, D
        INX H           ; Store odd count at 2601H
        MOV M, E
        HLT