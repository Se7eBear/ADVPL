User Function MA410COR()
    Local aCores := PARAMIXB
    Local nI     := 0

    For nI := 1 To Len(aCores)
        If aCores[nI][2] == "ENABLE"
            aCores[nI][2] := "CHECKOK"
        ElseIf aCores[nI][2] == "DISABLE"
            aCores[nI][2] := "BR_CANCEL"
        ElseIf aCores[nI][2] == "BR_AMARELO"
            aCores[nI][2] := "GCTPIMSE"
        EndIf
    Next nI
Return aCores
