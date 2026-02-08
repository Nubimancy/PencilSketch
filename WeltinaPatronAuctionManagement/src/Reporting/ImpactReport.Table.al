namespace Nubimancy.PatronAuction.Reporting;

using Nubimancy.PatronAuction.Patronage;

table 57030 ImpactReport
{
    Caption = 'Impact Report';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the impact report.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; PatronNo.; Code[20])
        {
            Caption = 'Patron No.';
            ToolTip = 'Specifies the customer number of the patron.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(3; PatronName; Text[100])
        {
            Caption = 'Patron Name';
            ToolTip = 'Specifies the name of the patron.';
            ApplicationArea = All;
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Patron No.")));
            Editable = false;
        }
        field(4; ReportDate; Date)
        {
            Caption = 'Report Date';
            ToolTip = 'Specifies the date the report was generated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; ReportingPeriodStart; Date)
        {
            Caption = 'Reporting Period Start';
            ToolTip = 'Specifies the start of the reporting period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; ReportingPeriodEnd; Date)
        {
            Caption = 'Reporting Period End';
            ToolTip = 'Specifies the end of the reporting period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; TotalFundingContributed; Decimal)
        {
            Caption = 'Total Funding Contributed';
            ToolTip = 'Specifies the total funding contributed during the period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; ConservationProgramsSupported; Integer)
        {
            Caption = 'Conservation Programs Supported';
            ToolTip = 'Specifies the number of conservation programs supported.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; SpeciesPopulationsImpacted; Integer)
        {
            Caption = 'Species Populations Impacted';
            ToolTip = 'Specifies the number of species populations impacted by funding.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; EducationalOutreachCount; Integer)
        {
            Caption = 'Educational Outreach Count';
            ToolTip = 'Specifies the number of educational outreach participants reached.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; ImpactSummary; Text[250])
        {
            Caption = 'Impact Summary';
            ToolTip = 'Specifies a narrative summary of the patron funding impact.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; ConservationOutcomes; Text[250])
        {
            Caption = 'Conservation Outcomes';
            ToolTip = 'Specifies the conservation outcomes achieved with funding.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; NamedProgramReference; Text[100])
        {
            Caption = 'Named Program Reference';
            ToolTip = 'Specifies the named program recognition reference.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(14; BreedingEvents; Integer)
        {
            Caption = 'Breeding Events';
            ToolTip = 'Specifies the number of successful breeding events during the period.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; HabitatImprovements; Text[250])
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
