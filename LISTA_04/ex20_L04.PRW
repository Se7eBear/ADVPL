#include "totvs.ch"
#include "FWMVCDef.ch"

User Function ex20_L04()
    Local oBrowse := FWMBrowse():New()
    Private cCadastro := "Cadastro de Alunos"

    oBrowse:SetAlias("ZA2")
    oBrowse:SetDescription("Cadastro de Alunos")
    oBrowse:AddLegend("YearSum(ZA2_DTNASC, 18) <= Date()", "GREEN", "Aluno com 18 anos ou mais")
    oBrowse:AddLegend("YearSum(ZA2_DTNASC, 18) > Date()", "RED", "Aluno com menos de 18 anos")
    oBrowse:Activate()
Return Nil

Static Function MenuDef()
    Local aRotina := {}

    ADD OPTION aRotina TITLE "Pesquisar"  ACTION "AxPesqui"     OPERATION 1 ACCESS 0
    ADD OPTION aRotina TITLE "Visualizar" ACTION "AxVisual"     OPERATION 2 ACCESS 0
    ADD OPTION aRotina TITLE "Incluir"    ACTION "AxInclui"     OPERATION 3 ACCESS 0
    ADD OPTION aRotina TITLE "Alterar"    ACTION "AxAltera"     OPERATION 4 ACCESS 0
    ADD OPTION aRotina TITLE "Excluir"    ACTION "AxDeleta"     OPERATION 5 ACCESS 0
    ADD OPTION aRotina TITLE "Legendas"   ACTION "U_ex20Leg()"  OPERATION 6 ACCESS 0
Return aRotina

User Function ex20Leg()
    Local oLegenda := FWLegend():New()

    oLegenda:Add("", "GREEN", "Aluno com 18 anos ou mais")
    oLegenda:Add("", "RED",   "Aluno com menos de 18 anos")
    oLegenda:View()
    DelClassIntf()
Return Nil
