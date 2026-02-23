namespace Nubimancy.MultiHabitat.Survey;

/// <summary>
/// Stores structured finding entries within an EcologicalSurvey record. Each line
/// represents a discrete observation or finding with category, severity, description,
/// and recommended action — producing a formal deliverable for client or research use.
/// </summary>
table 58020 SurveyFinding
{
    Caption = 'Survey Finding';
    DataClassification = CustomerContent;

    fields
    {
        field(1; SurveyNo.; Code[20])
        {
            Caption = 'Survey No.';
            NotBlank = true;
            TableRelation = "Ecological Survey".SurveyNo.;
            ToolTip = 'Specifies the ecological survey this finding belongs to.';
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            NotBlank = true;
            ToolTip = 'Specifies the line number of this finding within the survey.';
        }
        field(10; FindingCategory; Text[50])
        {
            Caption = 'Finding Category';
            ToolTip = 'Specifies the category of this ecological finding (e.g., Species Presence, Habitat Degradation, Invasive Species, Water Quality, Soil Health).';
        }
        field(11; Severity; Integer)
        {
            Caption = 'Severity';
            MinValue = 1;
            MaxValue = 5;
            ToolTip = 'Specifies the severity of this finding (1 = minor observation, 5 = critical ecological concern).';
        }
        field(20; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the detailed description of this ecological finding.';
        }
        field(30; RecommendedAction; Text[250])
        {
            Caption = 'Recommended Action';
            ToolTip = 'Specifies the recommended remediation or monitoring action in response to this finding.';
        }
        field(40; FollowUpRequired; Boolean)
        {
            Caption = 'Follow-Up Required';
            ToolTip = 'Specifies whether this finding requires a follow-up survey or action to be scheduled.';
        }
        field(41; FollowUpDueDate; Date)
        {
            Caption = 'Follow-Up Due Date';
            ToolTip = 'Specifies the target date for completing the required follow-up.';
        }
    }

    keys
    {
        key(PK; SurveyNo., LineNo.)
        {
            Clustered = true;
        }
        key(SurveyKey; SurveyNo.)
        {
        }
        key(SeverityKey; SurveyNo., Severity)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SurveyNo., LineNo., FindingCategory, Severity)
        {
        }
    }
}
