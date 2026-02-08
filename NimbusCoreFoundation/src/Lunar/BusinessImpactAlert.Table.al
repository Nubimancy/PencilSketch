namespace Nubimancy.CoreFoundation.Lunar;

table 80043 BusinessImpactAlert
{
    Caption = 'Business Impact Alert';
    DataClassification = CustomerContent;
    DrillDownPageId = "Business Impact Alerts";
    LookupPageId = "Business Impact Alerts";

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; AlertDate; Date)
        {
            Caption = 'Alert Date';
            ToolTip = 'Specifies the date this alert is relevant for.';
        }
        field(20; ImpactType; Enum "Business Impact Type")
        {
            Caption = 'Impact Type';
            ToolTip = 'Specifies the type of business impact (Route Danger, Ingredient Availability, etc.).';
        }
        field(30; "Severity"; Option)
        {
            Caption = 'Severity';
            OptionMembers = " ",Low,Medium,High,Critical;
            OptionCaption = ' ,Low,Medium,High,Critical';
            ToolTip = 'Specifies the severity of this business impact.';
        }
        field(40; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the business impact.';
        }
        field(50; SilvaraPhase; Enum "Cycle Phase")
        {
            Caption = 'Silvara Phase';
            ToolTip = 'Specifies Silvara''s phase when this alert applies.';
        }
        field(51; CoprusPhase; Enum "Cycle Phase")
        {
            Caption = 'Coprus Phase';
            ToolTip = 'Specifies Coprus''s phase when this alert applies.';
        }
        field(60; ApplicationAreaFilter; Text[100])
        {
            Caption = 'Application Area Filter';
            ToolTip = 'Specifies which hero application areas should see this alert (e.g., Nubimancy-Logistics).';
        }
        field(70; Acknowledged; Boolean)
        {
            Caption = 'Acknowledged';
            ToolTip = 'Specifies whether this alert has been acknowledged by the user.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(DateKey; "Alert Date", "Impact Type")
        {
        }
    }
}
