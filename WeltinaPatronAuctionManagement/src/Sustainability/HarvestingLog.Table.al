namespace Nubimancy.PatronAuction.Sustainability;

table 57011 "Harvesting Log"
{
    Caption = 'Harvesting Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the harvesting record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species from which the component was harvested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; "Creature Code"; Code[20])
        {
            Caption = 'Creature Code';
            ToolTip = 'Specifies the individual creature from which the component was harvested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; "Component Type"; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of component harvested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity harvested.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(6; "Harvest Date"; Date)
        {
            Caption = 'Harvest Date';
            ToolTip = 'Specifies the date of harvesting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Collection Method"; Text[100])
        {
            Caption = 'Collection Method';
            ToolTip = 'Specifies the method used for collection (e.g., Natural molting).';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Harvester Code"; Code[20])
        {
            Caption = 'Harvester Code';
            ToolTip = 'Specifies the personnel who performed the harvesting.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Quota Entry No."; Integer)
        {
            Caption = 'Quota Entry No.';
            ToolTip = 'Specifies the related harvesting quota entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Harvesting Quota"."Entry No.";
        }
        field(10; "Sustainability Certified"; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether this harvest has been sustainability certified.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Certification Date"; Date)
        {
            Caption = 'Certification Date';
            ToolTip = 'Specifies the date of sustainability certification.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Origin Region"; Text[100])
        {
            Caption = 'Origin Region';
            ToolTip = 'Specifies the origin region of the harvested component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about the harvesting.';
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
        key(SpeciesDate; "Species Code", "Harvest Date")
        {
        }
        key(CreatureKey; "Creature Code")
        {
        }
    }
}
