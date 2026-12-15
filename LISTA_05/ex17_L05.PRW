#include "totvs.ch"

User Function ex17_L05()
    Local aNums      := Array(8)
    Local lCarregado := .F.
    Local nOpc       := 0
    Local nI         := 0
    Local nJ         := 0
    Local nAux       := 0
    Local nPos       := 0
    Local nSoma      := 0
    Local nCont      := 0
    Local nMaior     := 0
    Local nMenor     := 0
    Local cMsg       := ""

    Do While .T.
        nOpc := Menu()

        If nOpc == 0
            Exit
        ElseIf nOpc == 1
            aEval(aNums, {|x, i| aNums[i] := Val(FWInputBox("Digite o elemento " + cValToChar(i), Space(10)))})
            lCarregado := .T.
        ElseIf !lCarregado
            FWAlertWarning("O array esta vazio. Carregue os valores pela opcao 1.", "Array vazio")
        ElseIf nOpc == 2
            FWAlertInfo(Txt(aNums), "Conteudo do array")
        ElseIf nOpc == 3
            ASort(aNums)
            FWAlertInfo(Txt(aNums), "Ordem crescente")
        ElseIf nOpc == 4
            ASort(aNums, , , {|x, y| x > y})
            FWAlertInfo(Txt(aNums), "Ordem decrescente")
        ElseIf nOpc == 5
            nAux := Val(FWInputBox("Digite o valor a pesquisar", Space(10)))
            nPos := AScan(aNums, nAux)
            FWAlertInfo(IIf(nPos > 0, "Encontrado na posicao " + cValToChar(nPos), "Valor nao encontrado"), "Pesquisa")
        ElseIf nOpc == 6 .Or. nOpc == 7
            nSoma := 0
            aEval(aNums, {|x| nSoma += x})
            FWAlertInfo(IIf(nOpc == 6, "Somatorio: " + cValToChar(nSoma), "Media: " + cValToChar(nSoma / Len(aNums))), "Resultado")
        ElseIf nOpc == 8
            nMaior := aNums[1]
            nMenor := aNums[1]
            aEval(aNums, {|x| nMaior := Max(nMaior, x), nMenor := Min(nMenor, x)})
            FWAlertInfo("Maior: " + cValToChar(nMaior) + CRLF + "Menor: " + cValToChar(nMenor), "Maior e menor")
        ElseIf nOpc == 9
            For nI := Len(aNums) To 2 Step -1
                nJ := Randomize(1, nI + 1)
                nAux     := aNums[nI]
                aNums[nI] := aNums[nJ]
                aNums[nJ] := nAux
            Next nI
            FWAlertInfo(Txt(aNums), "Array embaralhado")
        ElseIf nOpc == 10
            cMsg := ""
            For nI := 1 To Len(aNums)
                If AScan(aNums, aNums[nI]) == nI      // 1a vez que o valor aparece
                    nCont := 0
                    aEval(aNums, {|x| nCont += IIf(x == aNums[nI], 1, 0)})
                    If nCont > 1
                        cMsg += "Valor " + cValToChar(aNums[nI]) + " aparece " + cValToChar(nCont) + " vezes" + CRLF
                    EndIf
                EndIf
            Next nI
            FWAlertInfo(IIf(Empty(cMsg), "Nenhum valor se repete.", cMsg), "Valores repetidos")
        EndIf
    EndDo
Return Nil

Static Function Txt(aArr)
    Local cTxt := ""
    aEval(aArr, {|x| cTxt += cValToChar(x) + ", "})
Return Left(cTxt, Len(cTxt) - 2)

Static Function Menu()
    Local oDlg
    Local oCombo
    Local nOpc   := 0
    Local aItens := StrTokArr("1 - Carregar;2 - Exibir;3 - Ordem crescente;4 - Ordem decrescente;5 - Pesquisar valor;6 - Somatorio;7 - Media;8 - Maior e menor;9 - Embaralhar;10 - Valores repetidos", ";")
    Local cItem  := aItens[1]

    DEFINE MSDIALOG oDlg TITLE "Menu - Array de 8 elementos" FROM 0, 0 TO 140, 360 PIXEL
    @ 15, 10 COMBOBOX oCombo VAR cItem ITEMS aItens SIZE 150, 12 OF oDlg PIXEL
    @ 40, 10 BUTTON "Executar" SIZE 50, 12 OF oDlg PIXEL ACTION (nOpc := oCombo:nAt, oDlg:End())
    @ 40, 70 BUTTON "Sair"     SIZE 50, 12 OF oDlg PIXEL ACTION (nOpc := 0, oDlg:End())
    ACTIVATE MSDIALOG oDlg CENTERED
Return nOpc
