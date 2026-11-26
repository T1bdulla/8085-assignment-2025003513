; Name: Abdullah Ezzeldin Abdulaziz Yehya
; Student ID: 2025003513
; Section: Section 5
; Question: Q1 - 8-Bit Addition with Carry

LXI H, 2500H
        MOV A, M
        INX H
        ADD M
        MOV B, A
        MVI A, 00H
        ADC A
        MOV C, A
        LXI H, 2502H
        MOV M, B
        INX H
        MOV M, C
        HLT