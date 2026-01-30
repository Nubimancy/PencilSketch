namespace Nubimancy.AleQuality.Quality;

table 62017 "Quality Incident"
{
    Caption = 'Quality Incident';
    DataClassification = CustomerContent;
    DrillDownPageId = "Quality Incident List";
    LookupPageId = "Quality Incident List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the unique identifier for this quality incident.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a brief description of the quality incident.';
        }
        field(10; "Incident Date"; Date)
        {
            Caption = 'Incident Date';
            ToolTip = 'Specifies the date the incident was detected.';
        }
        field(11; "Batch No."; Code[20])
        {
            Caption = 'Batch No.';
            ToolTip = 'Specifies the batch involved in this quality incident.';
        }
        field(12; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = CustomerContent;
            TableRelation = Item."No.";
            ToolTip = 'Specifies the item (ale) involved.';
        }
        field(13; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor that produced the affected batch.';
        }
        field(20; "Detected At Checkpoint"; Code[20])
        {
            Caption = 'Detected At Checkpoint';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
            ToolTip = 'Specifies the checkpoint where the issue was detected.';
        }
        field(21; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the location where the incident was detected.';
        }
        field(30; "Quality Grade at Detection"; Enum "Quality Grade")
        {
            Caption = 'Quality Grade at Detection';
            ToolTip = 'Specifies the quality grade recorded when the incident was detected.';
        }
        field(31; "Root Cause"; Text[250])
        {
            Caption = 'Root Cause';
            ToolTip = 'Specifies the identified root cause of this quality incident.';
        }
        field(32; Resolution; Text[250])
        {
            Caption = 'Resolution';
            ToolTip = 'Specifies how this quality incident was resolved.';
        }
        field(33; Status; Option)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the incident investigation.';
            OptionMembers = Open,Investigating,"Root Cause Identified",Resolved,Closed;
            OptionCaption = 'Open,Investigating,Root Cause Identified,Resolved,Closed';
        }
        field(40; "Resolution Date"; Date)
        {
            Caption = 'Resolution Date';
            ToolTip = 'Specifies the date the incident was resolved.';
        }
        field(41; "Assigned To"; Text[100])
        {
            Caption = 'Assigned To';
            ToolTip = 'Specifies who is responsible for investigating this incident.';
        }
        field(50; "Reported By"; Text[100])
        {
            Caption = 'Reported By';
            ToolTip = 'Specifies who reported this quality incident.';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(BatchKey; "Batch No.")
        {
        }
        key(StatusKey; Status, "Incident Date")
        {
        }
        key(VendorKey; "Vendor No.", "Incident Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, Status, "Incident Date")
        {
        }
    }
}
