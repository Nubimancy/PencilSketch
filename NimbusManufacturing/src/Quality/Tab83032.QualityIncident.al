namespace Nubimancy.Manufacturing.Quality;

table 83032 "Quality Incident"
{
    Caption = 'Quality Incident';
    DataClassification = CustomerContent;
    LookupPageId = "Quality Incident List";
    DrillDownPageId = "Quality Incident List";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the quality incident.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Production Order No."; Code[20])
        {
            Caption = 'Production Order No.';
            ToolTip = 'Specifies the production order number where the incident occurred.';
            DataClassification = CustomerContent;
        }
        field(3; "Checkpoint Code"; Code[20])
        {
            Caption = 'Checkpoint Code';
            ToolTip = 'Specifies the quality checkpoint where the incident was identified.';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
        }
        field(4; "Incident Date"; Date)
        {
            Caption = 'Incident Date';
            ToolTip = 'Specifies the date when the incident occurred.';
            DataClassification = CustomerContent;
        }
        field(5; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the quality incident.';
            DataClassification = CustomerContent;
        }
        field(6; Severity; Option)
        {
            Caption = 'Severity';
            ToolTip = 'Specifies the severity level of the quality incident.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Minor,Major,Critical;
            OptionCaption = ' ,Minor,Major,Critical';
        }
        field(7; Resolution; Text[250])
        {
            Caption = 'Resolution';
            ToolTip = 'Specifies the resolution for the quality incident.';
            DataClassification = CustomerContent;
        }
        field(8; Resolved; Boolean)
        {
            Caption = 'Resolved';
            ToolTip = 'Specifies whether the quality incident has been resolved.';
            DataClassification = CustomerContent;
        }
        field(9; "Resolved Date"; Date)
        {
            Caption = 'Resolved Date';
            ToolTip = 'Specifies the date when the incident was resolved.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProductionOrder; "Production Order No.", "Incident Date")
        {
        }
        key(Status; Resolved, Severity)
        {
        }
    }
}
