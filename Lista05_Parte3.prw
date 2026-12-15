#include "totvs.ch"

/*
    Lista 05 - ADVPL - Exercicios 13 a 17
    Execute pelo SmartClient: U_ex13_L05, U_ex14_L05, ... U_ex17_L05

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

//------------------------------------------------------------
// 17 - Menu com operacoes sobre um array numerico de 8 elementos
//------------------------------------------------------------
User Function ex17_L05()
    Local aNums      := Array(8)
    Local lCarregado := .F.
    Local nOpc       := 0

    Do While .T.
        nOpc := Menu()

        If nOpc == 0
            Exit
        ElseIf nOpc == 1
            Carregar(aNums)
            lCarregado := .T.
        ElseIf !lCarregado
            FWAlertWarning("O array esta vazio. Carregue os valores pela opcao 1.", "Array vazio")
        Else
            Do Case
                Case nOpc == 2
                    FWAlertInfo(ArrToTexto(aNums), "Conteudo do array")
                Case nOpc == 3
                    ASort(aNums)
                    FWAlertInfo(ArrToTexto(aNums), "Ordem crescente")
                Case nOpc == 4
                    ASort(aNums, , , {|x, y| x > y})
                    FWAlertInfo(ArrToTexto(aNums), "Ordem decrescente")
                Case nOpc == 5
                    Pesquisar(aNums)
                Case nOpc == 6
                    FWAlertInfo("Somatorio: " + cValToChar(Soma(aNums)), "Somatorio")
                Case nOpc == 7
                    FWAlertInfo("Media: " + cValToChar(Soma(aNums) / Len(aNums)), "Media")
                Case nOpc == 8
                    MaiorMenor(aNums)
                Case nOpc == 9
                    Embaralhar(aNums)
                    FWAlertInfo(ArrToTexto(aNums), "Array embaralhado")
                Case nOpc == 10
                    Repetidos(aNums)
            EndCase
        EndIf
    EndDo
Return Nil

// Tela de menu: devolve o numero da opcao (0 = sair/fechar)
Static Function Menu()
    Local oDlg
    Local oCombo
    Local nOpc   := 0
    Local aItens := {"1 - Carregar o array", ;
                     "2 - Exibir o conteudo", ;
                     "3 - Classificar em ordem crescente", ;
                     "4 - Classificar em ordem decrescente", ;
                     "5 - Pesquisar um valor", ;
                     "6 - Somatorio dos valores", ;
                     "7 - Media dos valores", ;
                     "8 - Maior e menor valor", ;
                     "9 - Embaralhar o conteudo", ;
                     "10 - Valores repetidos e quantidade"}
    Local cItem  := aItens[1]

    DEFINE MSDIALOG oDlg TITLE "Menu - Array de 8 elementos" FROM 0, 0 TO 140, 360 PIXEL

    @ 15, 10 COMBOBOX oCombo VAR cItem ITEMS aItens SIZE 150, 12 OF oDlg PIXEL
    @ 40, 10 BUTTON "Executar" SIZE 50, 12 OF oDlg PIXEL ACTION (nOpc := oCombo:nAt, oDlg:End())
    @ 40, 70 BUTTON "Sair"     SIZE 50, 12 OF oDlg PIXEL ACTION (nOpc := 0, oDlg:End())

    ACTIVATE MSDIALOG oDlg CENTERED
Return nOpc

Static Function Carregar(aArr)
    Local nI := 0

    For nI := 1 To Len(aArr)
        aArr[nI] := Val(FWInputBox("Digite o elemento " + cValToChar(nI) + " de " + cValToChar(Len(aArr)), Space(10)))
    Next nI
Return Nil

Static Function Soma(aArr)
    Local nSoma := 0
    Local nI    := 0

    For nI := 1 To Len(aArr)
        nSoma += aArr[nI]
    Next nI
Return nSoma

Static Function Pesquisar(aArr)
    Local nValor := Val(FWInputBox("Digite o valor a pesquisar", Space(10)))
    Local nPos   := AScan(aArr, nValor)

    If nPos > 0
        FWAlertInfo("Valor " + cValToChar(nValor) + " encontrado na posicao " + cValToChar(nPos) + ".", "Pesquisa")
    Else
        FWAlertWarning("Valor " + cValToChar(nValor) + " nao encontrado.", "Pesquisa")
    EndIf
Return Nil

Static Function MaiorMenor(aArr)
    Local nMaior := aArr[1]
    Local nMenor := aArr[1]
    Local nI     := 0

    For nI := 2 To Len(aArr)
        If aArr[nI] > nMaior
            nMaior := aArr[nI]
        ElseIf aArr[nI] < nMenor
            nMenor := aArr[nI]
        EndIf
    Next nI

    FWAlertInfo("Maior: " + cValToChar(nMaior) + CRLF + "Menor: " + cValToChar(nMenor), "Maior e menor")
Return Nil

// Embaralha no proprio array (Fisher-Yates)
Static Function Embaralhar(aArr)
    Local nI   := 0
    Local nJ   := 0
    Local nAux := 0

    For nI := Len(aArr) To 2 Step -1
        nJ := Randomize(1, nI + 1)           // sorteia de 1 ate nI
        nAux     := aArr[nI]
        aArr[nI] := aArr[nJ]
        aArr[nJ] := nAux
    Next nI
Return Nil

// So conta a partir da 1a ocorrencia de cada valor
Static Function Repetidos(aArr)
    Local nI    := 0
    Local nJ    := 0
    Local nCont := 0
    Local cMsg  := ""

    For nI := 1 To Len(aArr)
        If AScan(aArr, aArr[nI]) == nI       // 1a vez que o valor aparece
            nCont := 1
            For nJ := nI + 1 To Len(aArr)
                If aArr[nJ] == aArr[nI]
                    nCont++
                EndIf
            Next nJ

            If nCont > 1
                cMsg += "Valor " + cValToChar(aArr[nI]) + " aparece " + cValToChar(nCont) + " vezes" + CRLF
            EndIf
        EndIf
    Next nI

    If Empty(cMsg)
        cMsg := "Nenhum valor se repete."
    EndIf

    FWAlertInfo(cMsg, "Valores repetidos")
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
