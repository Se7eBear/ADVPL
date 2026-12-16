#include "totvs.ch"

/*
    Lista 05 - ADVPL - Exercicios 13 a 16
    Execute pelo SmartClient: U_ex13_L05, U_ex14_L05, U_ex15_L05 ou U_ex16_L05

    Salve em ANSI (CP1252). Strings sem acento de proposito.
    As Static Function no final sao compartilhadas pelos exercicios
    (se separar em varios .prw, copie para cada arquivo as que ele usar).
*/

//------------------------------------------------------------
// 13 - 50 letras MAIUSCULAS aleatorias (podem repetir)
//      Carga feita por funcao estatica chamada no programa principal
//------------------------------------------------------------
User Function ex13_L05()
    Local aLetras := CarregaMaius()

    FWAlertInfo(ArrToTexto(aLetras, " "), "50 letras maiusculas")
Return Nil

Static Function CarregaMaius()
    Local aArr := Array(50)
    Local nI   := 0

    For nI := 1 To Len(aArr)
        aArr[nI] := Chr(Randomize(65, 91))   // 65 = "A" ... 90 = "Z"
    Next nI
Return aArr

//------------------------------------------------------------
// 14 - 12 letras minusculas aleatorias, SEM repeticao
//      Carga e exibicao em funcoes estaticas
//------------------------------------------------------------
User Function ex14_L05()
    Local aLetras := CarregaMinus()

    ExibeMinus(aLetras)
Return Nil

Static Function CarregaMinus()
    Local aArr  := {}
    Local cChar := ""

    Do While Len(aArr) < 12
        cChar := Chr(Randomize(97, 123))     // 97 = "a" ... 122 = "z"
        If AScan(aArr, cChar) == 0           // so entra se ainda nao existe
            aAdd(aArr, cChar)
        EndIf
    EndDo
Return aArr

Static Function ExibeMinus(aArr)
    FWAlertInfo(ArrToTexto(aArr, " "), "12 letras minusculas sem repeticao")
Return Nil

//------------------------------------------------------------
// 15 - Ler 12 elementos e ordenar de forma crescente (sem ASORT)
//      Bubble sort com parada antecipada
//------------------------------------------------------------
User Function ex15_L05()
    Local aNums := LerArray(12, "A")

    Ordena(aNums)

    FWAlertInfo(ArrToTexto(aNums), "Ordem crescente")
Return Nil

Static Function Ordena(aArr)
    Local nI     := 0
    Local nJ     := 0
    Local nAux   := 0
    Local lTrocou := .F.

    For nI := 1 To Len(aArr) - 1
        lTrocou := .F.
        // a cada volta o maior "sobe" para o fim, entao o limite diminui
        For nJ := 1 To Len(aArr) - nI
            If aArr[nJ] > aArr[nJ + 1]
                nAux        := aArr[nJ]
                aArr[nJ]    := aArr[nJ + 1]
                aArr[nJ + 1] := nAux
                lTrocou := .T.
            EndIf
        Next nJ

        If !lTrocou      // nenhuma troca = ja esta ordenado
            Exit
        EndIf
    Next nI
Return Nil

//------------------------------------------------------------
// 16 - Nome + 3 notas + media de 4 alunos em um unico array
//      aAlunos[i] := {Nome, Nota1, Nota2, Nota3, Media}
//------------------------------------------------------------
User Function ex16_L05()
    Local aAlunos := Array(4)
    Local cNome   := ""
    Local nNota   := 0
    Local nSoma   := 0
    Local nI      := 0
    Local nJ      := 0
    Local cMsg    := ""

    // Leitura
    For nI := 1 To Len(aAlunos)
        cNome := AllTrim(FWInputBox("Nome do aluno " + cValToChar(nI), Space(30)))
        aAlunos[nI] := {cNome, 0, 0, 0, 0}
        nSoma := 0

        For nJ := 1 To 3
            nNota := Val(FWInputBox("Nota " + cValToChar(nJ) + " de " + cNome, Space(10)))
            aAlunos[nI][nJ + 1] := nNota
            nSoma += nNota
        Next nJ

        aAlunos[nI][5] := nSoma / 3
    Next nI

    // Exibicao
    For nI := 1 To Len(aAlunos)
        cMsg += "Nome: " + aAlunos[nI][1] + CRLF
        cMsg += "Notas: " + cValToChar(aAlunos[nI][2]) + " / " + ;
                            cValToChar(aAlunos[nI][3]) + " / " + ;
                            cValToChar(aAlunos[nI][4]) + CRLF
        cMsg += "Media: " + Transform(aAlunos[nI][5], "@E 999.99") + CRLF + CRLF
    Next nI

    FWAlertInfo(cMsg, "Boletim")
Return Nil

//============================================================
// AUXILIARES COMPARTILHADAS
//============================================================
Static Function LerArray(nTam, cNome)
    Local aArray := Array(nTam)
    Local nI     := 0

    For nI := 1 To nTam
        aArray[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " do array " + cNome, Space(10)))
    Next nI
Return aArray

// Junta os elementos em texto, sem separador sobrando no fim
Static Function ArrToTexto(aArr, cSep)
    Local cTxt := ""
    Local nI   := 0

    Default cSep := ", "

    For nI := 1 To Len(aArr)
        cTxt += cValToChar(aArr[nI])
        If nI < Len(aArr)
            cTxt += cSep
        EndIf
    Next nI
Return cTxt
