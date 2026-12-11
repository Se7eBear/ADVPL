User Function ex02_L05()
    Local aNums := Array(10)
    Local cMsg := ""
    Local nI := 0

    for nI := 1 to Len(aNums)
        aNums[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " de " + cValToChar(Len(aNums)), Space(10)))
    Next nI

    For nI := Len(aNums) To 1 Step -1
        cMsg += cValToChar(aNums[nI]) + ", "
    Next nI

    cMsg := Left(cMsg, Len(cMsg) - 2)

    FWAlertInfo(cMsg, "Ordem inversa")
Return Nil
