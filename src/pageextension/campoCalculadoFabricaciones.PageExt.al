namespace al.examen.final;

pageextension 50100 campoCalculadoFabricaciones extends Microsoft.Inventory.Item."Item Card"
{
    layout
    {
        addafter(Item)
        {
            group("calculoFecha")
            {
                Caption = 'Cálculo de Fechas';

                field("Fecha Inicio"; Rec."Fecha Inicio")
                {
                    Caption = 'Fecha de inicio';
                    ApplicationArea = All;
                    ToolTip = 'Selecciona la fecha de inicio';
                    trigger onValidate()
                    begin
                        actualizarfabricados();
                    end;
                }

                field("Fecha Fin"; Rec."Fecha Fin")
                {
                    Caption = 'Fecha de fin';
                    ApplicationArea = All;
                    ToolTip = 'Selecciona la fecha de finalización';
                    trigger onValidate()
                    begin
                        actualizarfabricados();
                    end;
                }

                field("fabricacionesTotales"; Rec."Total fabricado")
                {
                    ApplicationArea = All;
                    Caption = 'fabricaciones de periodo';
                    ToolTip = 'fabricaciones durante el perido seleccionado';
                    Style = Strong;
                }
            }
        }
    }

    local procedure actualizarfabricados()
    var
        fabricaciones: Record al.examen.final.fabricationOrderRegistered;
        fabricado: Decimal;
    begin
        if Rec."No." = '' then
            exit;
        if (Rec."Fecha Inicio" = 0D) or (Rec."Fecha Fin" = 0D) then
            exit;
        fabricado := 0;
        fabricaciones.SetRange(idProducto, Rec."No.");
        if fabricaciones.FindSet() then
            repeat
                if DT2Date(fabricaciones.SystemCreatedAt) <= Rec."Fecha Fin" then
                    if DT2Date(fabricaciones.SystemCreatedAt) >= Rec."Fecha Inicio" then
                        fabricado := fabricado + fabricaciones.Cantidad;
            until fabricaciones.Next() = 0;

        Rec."Total Fabricado" := fabricado;
        Rec.Modify(true);
    end;


}
