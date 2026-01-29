namespace Nubimancy.PatronAuction.Reporting;

using Nubimancy.PatronAuction.Patronage;

table 57030 "Impact Report"
{
    Caption = 'Impact Report';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the impact report.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; "Patron No."; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; "Patron Name"; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the patron.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patron No.")));
            Editable = false;
        }
        field(4; "Report Date"; Date)
        {
            Caption = 'Report Date';
            ToolTip = 'Specifies the date the report was generated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; "Reporting Period Start"; Date)
        {
            Caption = 'Reporting Period Start';
            ToolTip = 'Specifies the start of the reporting period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; "Reporting Period End"; Date)
        {
            Caption = 'Reporting Period End';
            ToolTip = 'Specifies the end of the reporting period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; "Total Funding Contributed"; Decimal)
        {
            Caption = 'Total Funding Contributed';
            ToolTip = 'Specifies the total funding contributed during the period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; "Conservation Programs Supported"; Integer)
        {
            Caption = 'Conservation Programs Supported';
            ToolTip = 'Specifies the number of conservation programs supported.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; "Species Populations Impacted"; Integer)
        {
            Caption = 'Species Populations Impacted';
            ToolTip = 'Specifies the number of species populations impacted by funding.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; "Educational Outreach Count"; Integer)
        {
            Caption = 'Educational Outreach Count';
            ToolTip = 'Specifies the number of educational outreach participants reached.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; "Impact Summary"; Text[250])
        {
            Caption = 'Impact Summary';
            ToolTip = 'Specifies a narrative summary of the patron funding impact.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; "Conservation Outcomes"; Text[250])
        {
            Caption = 'Conservation Outcomes';
            ToolTip = 'Specifies the conservation outcomes achieved with funding.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; "Named Program Reference"; Text[100])
        {
            Caption = 'Named Program Reference';
            ToolTip = 'Specifies the named program recognition reference.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; "Breeding Events"; Integer)
        {
            Caption = 'Breeding Events';
            ToolTip = 'Specifies the number of successful breeding events during the period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; "Habitat Improvements"; Text[250])
        {
            Caption = 'Habitat Improvements';
            ToolTip = 'Specifies the habitat improvements funded.';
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
        key(PatronKey; "Patron No.", "Report Date")
        {
        }
    }
}
