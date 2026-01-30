namespace Nubimancy.PatronAuction.Provenance;

table 57023 "Component Provenance"
{
    Caption = 'Component Provenance';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the provenance record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the auction lot associated with this provenance record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Harvesting Log Entry No."; Integer)
        {
            Caption = 'Harvesting Log Entry No.';
            ToolTip = 'Specifies the related harvesting log entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Creature Code"; Code[20])
        {
            Caption = 'Creature Code';
            ToolTip = 'Specifies the individual creature source.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Component Type"; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Collection Date"; Date)
        {
            Caption = 'Collection Date';
            ToolTip = 'Specifies the date the component was collected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Collection Method"; Text[100])
        {
            Caption = 'Collection Method';
            ToolTip = 'Specifies the method used for collection.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Origin Region"; Text[100])
        {
            Caption = 'Origin Region';
            ToolTip = 'Specifies the origin region of the component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Conservation Status"; Text[50])
        {
            Caption = 'Conservation Status';
            ToolTip = 'Specifies the conservation status of the source species.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Sustainability Certified"; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether this component is sustainability certified.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Provenance Status"; Enum "Provenance Status")
        {
            Caption = 'Provenance Status';
            ToolTip = 'Specifies the current provenance documentation status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Buyer No."; Code[20])
        {
            Caption = 'Buyer No.';
            ToolTip = 'Specifies the customer number of the buyer after transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(14; "Transfer Date"; Date)
        {
            Caption = 'Transfer Date';
            ToolTip = 'Specifies the date of ownership transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; "Transfer Price"; Decimal)
        {
            Caption = 'Transfer Price';
            ToolTip = 'Specifies the price at transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(16; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of this component in the provenance chain.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(17; "Source Percentage"; Decimal)
        {
            Caption = 'Source Percentage';
            ToolTip = 'Specifies the percentage contribution from this source creature.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(18; "Authentication Reference"; Text[100])
        {
            Caption = 'Authentication Reference';
            ToolTip = 'Specifies the authentication reference from Delyra Art of Facts.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(LotKey; "Lot No.")
        {
        }
        key(HarvestKey; "Harvesting Log Entry No.")
        {
        }
    }
}
