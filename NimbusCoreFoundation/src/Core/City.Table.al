namespace Nimbus.Core.Foundation;

/// <summary>
/// Table City (ID 80001) - Master registry of all cities in the magical realm network
/// Supports cross-realm trade routing, guild coordination, and cultural commerce rules
/// </summary>
table 80001 "City"  // Object ID allocated from range 80000-87999
{
    Caption = 'City';
    DataClassification = CustomerContent;
    LookupPageId = "City List";
    DrillDownPageId = "City List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; "Name"; Text[100])
        {
            Caption = 'City Name';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(3; "Realm"; Code[20])
        {
            Caption = 'Realm Code';
            DataClassification = CustomerContent;
            TableRelation = "Realm";
        }
        field(4; "Population"; Integer)
        {
            Caption = 'Population';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(5; "Trade Hub"; Boolean)
        {
            Caption = 'Trade Hub';
            DataClassification = CustomerContent;
        }
        field(6; "Portal Gateway"; Boolean)
        {
            Caption = 'Portal Gateway Available';
            DataClassification = CustomerContent;
        }
        field(7; "Cultural Affinity"; Enum "Cultural Affinity")
        {
            Caption = 'Cultural Affinity';
            DataClassification = CustomerContent;
        }
        field(8; "Commerce Rules"; Code[20])
        {
            Caption = 'Commerce Rules';
            DataClassification = CustomerContent;
            TableRelation = "Commerce Rules";
        }
        field(9; "Mayor Contact"; Text[100])
        {
            Caption = 'Mayor Contact';
            DataClassification = CustomerContent;
        }
        field(10; "Coordinates X"; Decimal)
        {
            Caption = 'X Coordinate';
            DataClassification = CustomerContent;
        }
        field(11; "Coordinates Y"; Decimal)
        {
            Caption = 'Y Coordinate';
            DataClassification = CustomerContent;
        }
        field(12; "Established Date"; Date)
        {
            Caption = 'Established Date';
            DataClassification = CustomerContent;
        }
        field(13; "Last Updated"; DateTime)
        {
            Caption = 'Last Updated';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
        key(ByRealm; "Realm", "Name")
        {
        }
        key(ByTradeHub; "Trade Hub", "Realm")
        {
        }
    }

    trigger OnInsert()
    begin
        "Last Updated" := CurrentDateTime;
    end;

    trigger OnModify()
    begin
        "Last Updated" := CurrentDateTime;
    end;
}
