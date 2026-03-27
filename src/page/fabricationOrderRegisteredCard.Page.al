namespace al.examen.final;

page 50104 fabricationOrderRegisteredCard
{
    ApplicationArea = All;
    UsageCategory = Documents;
    Caption = 'Orden de fabricación';
    PageType = Card;
    SourceTable = fabricationOrderRegistered;
    Editable = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'Datos generales';

                field(Producto; Rec.Producto)
                {
                    ToolTip = 'Producto';
                }
                field(Cantidad; Rec.Cantidad)
                {
                    ToolTip = 'Cantidad';
                }
                field(Cliente; Rec.Cliente)
                {
                    ApplicationArea = All;
                    Caption = 'Cliente';
                    ToolTip = 'Nombre del Cliente';
                }
                field("Nombre del cliente"; Rec."Nombre Cliente")
                {
                    ApplicationArea = All;
                    Caption = 'Cliente';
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
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        this.gBlobAsTxt := this.code.blobFuncionSobrecargada(Rec);
    end;

    var
        code: Codeunit al.examen.final.funcionesReutilizables;
        gBlobAsTxt: Text;
}

