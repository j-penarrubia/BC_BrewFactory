namespace al.examen.final;

tableextension 50100 ItemExt extends Microsoft.Inventory.Item.Item
{
    fields
    {
        field(50100; "Parent Category"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Microsoft.Inventory.Item."Item Category"."Parent Category" where(Code = field("Item Category Code")));//ESTA FÓRMULA LA HE PUESTO PARA QUE ME QUITASE EL WARNING, PERO NO SE USA.
        }
        field(50103; "Fecha Inicio"; Date)
        {
            Caption = 'Fecha Inicio';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadWrite;
        }

        field(50101; "Fecha Fin"; Date)
        {
            Caption = 'Fecha Fin';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadWrite;
        }

        field(50102; "Total fabricado"; Integer)
        {
            Caption = 'Total fabricado';
            FieldClass = Normal;
            Editable = false;
            DataClassification = CustomerContent;
        }
    }
    trigger OnBeforeDelete()
    var
        fabricacionesPendientes: Record fabricationOrder;
        fabricacionesRegistradas: Record fabricationOrderRegistered;
        configuracion: Record al.examen.final.setup;
        msg: Notification;
        isHandled: Boolean;
    begin
        configuracion.SetLoadFields(controlBorrado);
        configuracion.get();
        if configuracion.controlBorrado = configuracion.controlBorrado::suscripcion then
            OnBeforeDeleteProduct(Rec, isHandled);
        if isHandled then exit;
        begin
            fabricacionesPendientes.SetLoadFields(idProducto);
            if fabricacionesPendientes.FindSet() then
                repeat
                    if Rec."No." = fabricacionesPendientes.idProducto then
                        Error(gDeleteErr);
                until fabricacionesPendientes.Next() = 0;
            fabricacionesRegistradas.SetLoadFields(idProducto);
            if fabricacionesRegistradas.FindSet() then
                repeat
                    if Rec."No." = fabricacionesRegistradas.idProducto then
                        Error(gDeleteErr);
                until fabricacionesRegistradas.Next() = 0;
            msg.Scope(NotificationScope::LocalScope);
            msg.Message := gDeleteOkMsg;
            msg.send();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeleteProduct(var Rec: Record Microsoft.Inventory.Item.Item; var isHandled: Boolean)
    begin
    end;

    var
        gDeleteErr: Label 'No se puede eliminar este producto porque existe en la tabla de fabricaciones';
        gDeleteOkMsg: Label 'El producto se ha eliminado con éxito';

}
