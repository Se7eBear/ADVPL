#include "totvs.ch"

User Function ex07_L04()

    Local cUser            := FWInputBox("Cadastre seu username:")
    Local cPassword        := FWInputBox("Cadastre sua senha:")
    Local cConfirmPassword := FWInputBox("Confirme sua senha:")
    Local cChar            := ""
    Local nPos             := 0
    Local nCode            := 0
    Local lUpper           := .F.
    Local lNumber          := .F.
    Local lSymbol          := .F.

    If Len(cUser) <= 5
        FWAlertInfo("O username deve possuir mais de 5 caracteres.", "Cadastro")
        Return Nil
    EndIf

    If cPassword != cConfirmPassword
        FWAlertInfo("A senha e a confirmação não são iguais.", "Cadastro")
        Return Nil
    EndIf

    If Len(cPassword) < 6
        FWAlertInfo("A senha deve possuir ao menos 6 caracteres.", "Cadastro")
        Return Nil
    EndIf

    For nPos := 1 To Len(cPassword)
        cChar := SubStr(cPassword, nPos, 1)
        nCode := Asc(cChar)

        If nCode >= 65 .And. nCode <= 90
            lUpper := .T.
        ElseIf nCode >= 48 .And. nCode <= 57
            lNumber := .T.
        ElseIf (nCode >= 33 .And. nCode <= 47) .Or. ;
               (nCode >= 58 .And. nCode <= 64) .Or. ;
               (nCode >= 91 .And. nCode <= 96) .Or. ;
               (nCode >= 123 .And. nCode <= 126)
            lSymbol := .T.
        EndIf
    Next nPos

    If !lUpper .Or. !lNumber .Or. !lSymbol
        FWAlertInfo("A senha precisa ter uma letra maiúscula, um número e um símbolo.", "Cadastro")
        Return Nil
    EndIf

    FWAlertInfo("Cadastro realizado com sucesso!", "Cadastro")

Return Nil
