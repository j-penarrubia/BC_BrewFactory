namespace al.examen.final;

page 50102 fabricationOrderRegisteredList
{
    ApplicationArea = All;
    Caption = 'Ordenes de fabricación registradas';
    PageType = List;
    SourceTable = fabricationOrderRegistered;
    CardPageId = al.examen.final.fabricationOrderRegisteredCard;
    UsageCategory = Lists;
    AdditionalSearchTerms = 'curso, examen, registradas, "ordenes registradas", fabricacion';
    InsertAllowed = false;
    DeleteAllowed = false;
    Editable = false;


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
}