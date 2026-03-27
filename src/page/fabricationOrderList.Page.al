namespace al.examen.final;

page 50101 fabricationOrderList
{
    ApplicationArea = All;
    Caption = 'Órdenes de fabricación sin registrar';
    PageType = List;
    SourceTable = fabricationOrder;
    UsageCategory = Lists;
    CardPageId = al.examen.final.fabricationOrderCard;
    AdditionalSearchTerms = 'curso, examen, fabricar, "sin registrar", "ordenes sin registrar", fabricacion';
    InsertAllowed = false;
    DeleteAllowed = true;
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.id)
                {
                    ApplicationArea = All;
                    ToolTip = 'Nº de registro';
                }
                field(Producto; Rec.Producto)
                {
                    ApplicationArea = All;
                    ToolTip = 'Producto';
                }
                field(Cantidad; Rec.Cantidad)
                {
                    ApplicationArea = All;
                    ToolTip = 'Cantidad';
                }
                field("Nombre Cliente"; Rec."Nombre Cliente")
                {
                    ApplicationArea = All;
                    ToolTip = 'Nombre Cliente field.';
                }
                field("Fecha y hora"; Rec."Fecha y hora")
                {
                    ApplicationArea = All;
                    ToolTip = 'Fecha y hora de creación';
                }
                field(Registrar; Rec.Registrar)
                {
                    ToolTip = 'Registrar';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(pasarRegistradas)
            {
                Caption = 'Pasar a Registradas';
                ToolTip = 'Envía los registros seleccionados a la tabla de ordenes registradas';
                ApplicationArea = All;
                Image = MoveToNextPeriod;

                trigger OnAction()
                var
                    codeunit: Codeunit al.examen.final.funcionesReutilizables;
                begin
                    this.mostrarNotificacion(codeunit.registrar());
                end;
            }
        }
        area(Promoted)
        {
            group(Botones)
            {
                actionref(pasarRegistradasPromoted; pasarRegistradas)
                { }
            }
        }
    }

    local procedure mostrarNotificacion(pCuantos: integer)
    var
        notificacion: Notification;
        transferMsg: Label 'Se han traspasado %1 registros', Comment = '%1 = Number of records';
        noTransferMsg: Label 'No se ha traspasado ningún registro';
    begin
        if pCuantos > 0 then
            notificacion.Message(StrSubstNo(TransferMsg, pCuantos))
        else
            notificacion.Message(NoTransferMsg);

        notificacion.Scope(NotificationScope::LocalScope);
        notificacion.Send();
    end;

    var
}
