namespace al.examen.final;

page 50105 fabricationOrderCard
{
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Orden de fabricación';
    PageType = Card;
    SourceTable = fabricationOrder;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Datos generales';

                field(Producto; Rec.idProducto)
                {
                    ToolTip = 'Producto';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        this.filtrarProductos();
                    end;
                }
                field(nombreProducto; Rec.Producto)
                {
                    Caption = 'Nombre del producto';
                    ToolTip = 'Nombre Producto';
                }
                field(Cantidad; Rec.Cantidad)
                {
                    Caption = 'Cantidad en Litros';
                    ToolTip = 'Cantidad';
                }
                field(Cliente; Rec.Cliente)
                {
                    ApplicationArea = All;
                    Caption = 'id Cliente';
                    ToolTip = 'id del Cliente';

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Nombre Cliente");
                    end;
                }
                field("Nombre del cliente"; Rec."Nombre Cliente")
                {
                    ApplicationArea = All;
                    Caption = 'Nombre Cliente';
                    ToolTip = 'Nombre del Cliente';
                }
            }
            group(Metadata)
            {
                Caption = 'Datos de registro';

                field(id; Rec.id)
                {
                    ToolTip = 'Nº de registro';
                    Editable = false;
                }
                field("Fecha y hora"; Rec."Fecha y hora")
                {
                    ToolTip = 'Fecha y hora de creación';
                    Editable = false;
                }
            }
            group(Notes)
            {
                Caption = 'Notas y observaciones';

                field(Observaciones; this.gBlobAsTxt)
                {
                    Caption = 'Notas y Observaciones';
                    ToolTip = 'Anotaciones';
                    Multiline = true;

                    trigger OnValidate()
                    var
                        notif: Notification;
                        OutStr: OutStream;
                        blobAnterior: Text;
                    begin
                        blobAnterior := this.code.blobFuncionSobrecargada(Rec);

                        clear(Rec.Observaciones);
                        Rec.Observaciones.CreateOutStream(OutStr, TextEncoding::UTF8);
                        OutStr.WriteText(this.gBlobAsTxt);
                        Rec.Modify(true);

                        notif := this.code.blobFuncionSobrecargada(Rec, blobAnterior);
                        if notif.Message() <> '' then begin
                            notif.Scope(NotificationScope::LocalScope);
                            notif.send();
                        end;
                    end;
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        setup: Record al.examen.final.setup;
        NoSeriesMgt: Codeunit Microsoft.Foundation.NoSeries."No. Series";
    begin
        if Rec.id = '' then begin

            setup.SetLoadFields("No. Serie Fabricacion");
            setup.Get();
            Rec.Validate(Rec.id, NoSeriesMgt.GetNextNo(setup."No. Serie Fabricacion", WorkDate(), false));
            Rec.Validate(Rec."Fecha y hora", CurrentDateTime);
        end;
    end;

    trigger OnOpenPage()
    begin
        this.gBlobAsTxt := this.code.blobFuncionSobrecargada(Rec);
    end;

    local procedure filtrarProductos()
    var
        setup: Record al.examen.final.setup;
        item: Record Microsoft.Inventory.Item.Item;
        itemList: Page Microsoft.Inventory.Item."Item List";
    begin
        setup.Get();

        item.SetView(setup.filtroCerveza);
        itemList.SetTableView(item);
        itemList.LookupMode(true);

        if itemList.RunModal() = Action::LookupOK then begin
            itemList.GetRecord(item);
            Rec.Validate(Rec.idProducto, item."No.");
            Rec.Validate(Rec.producto, item.Description);
        end;
    end;

    var
        code: Codeunit al.examen.final.funcionesReutilizables;
        gBlobAsTxt: Text;
}

