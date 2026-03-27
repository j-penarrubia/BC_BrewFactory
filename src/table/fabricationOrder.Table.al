namespace al.examen.final;
using Microsoft.Inventory.Item;

table 50101 fabricationOrder
{
    Caption = 'fabricationOrder';
    DataClassification = CustomerContent;

    fields
    {
        field(10; id; Code[20])
        {
            Caption = 'id';
            DataClassification = SystemMetadata;
            AllowInCustomizations = AsReadWrite;
        }
        field(20; "Fecha y hora"; DateTime)
        {
            Caption = 'Fecha y hora';
            AllowInCustomizations = AsReadWrite;
        }
        field(30; Producto; text[100])
        {
            Caption = 'Nombre Producto';
            AllowInCustomizations = AsReadWrite;
            Editable = false;
        }
        field(35; idProducto; Code[20])
        {
            Caption = 'id de Producto';
            AllowInCustomizations = AsReadWrite;
            TableRelation = Microsoft.Inventory.Item.Item."No.";
        }
        field(40; Cantidad; Integer)
        {
            Caption = 'Cantidad';
            AllowInCustomizations = AsReadWrite;
        }
        field(50; Registrar; Boolean)
        {
            Caption = 'Registrar';
            AllowInCustomizations = AsReadWrite;
        }
        field(60; Observaciones; Blob)
        {
            Caption = 'Observaciones';
            AllowInCustomizations = AsReadWrite;
            trigger OnValidate()
            begin
                this.code.blobFuncionSobrecargada(Rec);
                rec.Modify(true);
            end;
        }
        field(70; Cliente; Code[20])
        {
            Caption = 'Cliente';
            DataClassification = EndUserIdentifiableInformation;
            AllowInCustomizations = AsReadWrite;
            TableRelation = Microsoft.Sales.Customer.Customer."No.";
        }
        field(80; "Nombre Cliente"; Text[100])
        {
            Caption = 'Nombre Cliente';
            FieldClass = FlowField;
            AllowInCustomizations = AsReadWrite;
            CalcFormula = lookup(Microsoft.Sales.Customer.Customer.Name where("No." = field(Cliente)));
            Editable = false;
        }
    }
    keys
    {
        key(PK; id)
        {
            Clustered = true;
        }
    }

    var
        code: Codeunit al.examen.final.funcionesReutilizables;
}
