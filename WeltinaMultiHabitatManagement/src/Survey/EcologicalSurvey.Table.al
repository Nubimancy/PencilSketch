namespace Nubimancy.MultiHabitat.Survey;

using Nubimancy.MultiHabitat.Warden;

/// <summary>
/// Records formal ecological survey engagements conducted by Warden teams within assigned territories.
/// Linked to WardenTerritory for geographic context. Produces structured, deliverable survey reports
/// that can be shared with clients or research partners.
/// </summary>
table 58019 EcologicalSurvey
{
    Caption = 'Ecological Survey';
    DataClassification = CustomerContent;
    DrillDownPageId = "Ecological Survey Card";
    LookupPageId = "Ecological Survey Card";

    fields
    {
        field(1; SurveyNo.; Code[20])
        {
            Caption = 'Survey No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique survey number.';
        }
        field(2; TerritoryCode; Code[20])
        {
            Caption = 'Territory Code';
            TableRelation = "Warden Territory".Code;
            NotBlank = true;
            ToolTip = 'Specifies the Warden territory in which this ecological survey is being conducted.';
        }
        field(10; SurveyDate; Date)
        {
            Caption = 'Survey Date';
            NotBlank = true;
            ToolTip = 'Specifies the date on which the field survey was or is being conducted.';
        }
        field(11; SurveyorWardenNo.; Code[20])
        {
            Caption = 'Surveyor Warden No.';
            ToolTip = 'Specifies the guild member code of the lead warden conducting this survey.';
        }
        field(12; SurveyorWardenName; Text[100])
        {
            Caption = 'Surveyor Warden Name';
            ToolTip = 'Specifies the name of the surveyor warden.';
        }
        field(20; Methodology; Text[100])
        {
            Caption = 'Methodology';
            ToolTip = 'Specifies the ecological survey methodology applied (e.g., Transect, Point Count, Camera Trap Grid, Acoustic Monitoring).';
        }
        field(30; Status; Enum SurveyStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current workflow status of this survey.';
        }
        field(40; FindingsSummary; Text[250])
        {
            Caption = 'Findings Summary';
            ToolTip = 'Specifies a high-level summary of the survey findings.';
        }
        field(50; No.ofFindings; Integer)
        {
            Caption = 'No. of Findings';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count("Survey Finding" where("Survey No." = field(SurveyNo.)));
            ToolTip = 'Specifies the number of structured finding entries for this survey.';
        }
        field(60; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the client for whom this survey is being conducted, if applicable.';
        }
        field(70; CompletedDate; Date)
        {
            Caption = 'Completed Date';
            ToolTip = 'Specifies the date the survey was finalised.';
        }
    }

    keys
    {
        key(PK; SurveyNo.)
        {
            Clustered = true;
        }
        key(TerritoryKey; TerritoryCode, SurveyDate)
        {
        }
        key(StatusKey; Status)
        {
        }
        key(WardenKey; SurveyorWardenNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SurveyNo., TerritoryCode, SurveyDate, Status)
        {
        }
        fieldgroup(Brick; SurveyNo., TerritoryCode, Methodology, SurveyDate, Status)
        {
        }
    }
}
