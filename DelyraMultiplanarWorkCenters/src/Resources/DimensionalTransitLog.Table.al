namespace Nubimancy.MultiPlanar.Resources;

using Nubimancy.MultiPlanar.Foundation;

table 59003 DimensionalTransitLog
{
    Caption = 'Dimensional Transit Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; DimensionalWorkCenter; Code[20])
        {
            Caption = 'Dimensional Work Center';
            ToolTip = 'Specifies the dimensional work center involved in the transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(3; TransitDirection; Enum "Transit Direction")
        {
            Caption = 'Transit Direction';
            ToolTip = 'Specifies the direction of the dimensional transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; TransitType; Option)
        {
            Caption = 'Transit Type';
            ToolTip = 'Specifies whether this is a material or staff transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = ' ',Material,Staff,Equipment;
            OptionCaption = ' ,Material,Staff,Equipment';
        }
        field(11; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            ToolTip = 'Specifies the item number for material transits.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
        }
        field(12; ResourceNo.; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number for staff/equipment transits.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(13; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity transited.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
        }
        field(20; RealWorldTransitDateTime; DateTime)
        {
            Caption = 'Real World Transit DateTime';
            ToolTip = 'Specifies the real-world date and time of transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(21; DimensionTransitDateTime; DateTime)
        {
            Caption = 'Dimension Transit DateTime';
            ToolTip = 'Specifies the pocket dimension date and time of transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(30; ProductionOrderNo.; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the related production order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; StabilityRatingatTransit; Enum "Stability Rating")
        {
            Caption = 'Stability Rating at Transit';
            ToolTip = 'Specifies the material stability rating at the time of transit.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; "Notes"; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies notes about this transit event.';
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
        key(WorkCenter; "Dimensional Work Center", "Real World Transit DateTime")
        {
        }
        key(Item; "Item No.", "Transit Direction")
        {
        }
    }
}
