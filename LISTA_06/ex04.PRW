User Function MA410LEG()
    Local aLeg := PARAMIXB
    Local nI   := 0

    For nI := 1 To Len(aLeg)
        If aLeg[nI][1] == "ENABLE"
            aLeg[nI][1] := "CHECKOK"
        ElseIf aLeg[nI][1] == "DISABLE"
            aLeg[nI][1] := "BR_CANCEL"
        ElseIf aLeg[nI][1] == "BR_AMARELO"
            aLeg[nI][1] := "GCTPIMSE"
        EndIf
    Next nI
Return aLeg
