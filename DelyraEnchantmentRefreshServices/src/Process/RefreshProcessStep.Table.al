namespace Nubimancy.EnchantRefresh.Process;

table 60011 "Refresh Process Step"
{
    Caption = 'Refresh Process Step';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Template Code"; Code[20])
        {
            Caption = 'Template Code';
            TableRelation = "Refresh Process Template".Code;
            ToolTip = 'Specifies the template this step belongs to.';
        }
        field(2; "Step No."; Integer)
        {
            Caption = 'Step No.';
            ToolTip = 'Specifies the sequence number of this step within the template.';
        }
        field(10; "Step Name"; Text[100])
        {
            Caption = 'Step Name';
            ToolTip = 'Specifies the name of this process step (e.g., Assessment, Diagnosis, Refresh).';
        }
        field(11; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a detailed description of what this step involves.';
        }
        field(20; "Estimated Duration (Hours)"; Decimal)
        {
            Caption = 'Estimated Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the estimated duration of this step in hours.';
        }
        field(21; "Max Duration (Hours)"; Decimal)
        {
            Caption = 'Max Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the maximum allowed duration for this step before escalation.';
        }
        field(22; "Rush Duration (Hours)"; Decimal)
        {
            Caption = 'Rush Duration (Hours)';
            DecimalPlaces = 1 : 1;
            MinValue = 0;
            ToolTip = 'Specifies the duration of this step when rush processing is applied.';
        }
        field(30; "Requires Client Approval"; Boolean)
        {
            Caption = 'Requires Client Approval';
            ToolTip = 'Specifies whether this step requires client approval before proceeding.';
        }
        field(31; "Send Notification"; Boolean)
        {
            Caption = 'Send Notification';
            ToolTip = 'Specifies whether a client notification is sent upon completing this step.';
        }
        field(32; "Notification Message"; Text[250])
        {
            Caption = 'Notification Message';
            ToolTip = 'Specifies the notification message template sent to the client.';
        }
        field(40; "Requires Lunar Alignment"; Boolean)
        {
            Caption = 'Requires Lunar Alignment';
            ToolTip = 'Specifies whether this step must be performed during a specific lunar phase.';
        }
        field(41; "Required Moon Phase"; Text[50])
        {
            Caption = 'Required Moon Phase';
            ToolTip = 'Specifies the required moon phase for this step (e.g., Full Moon Silvara).';
        }
        field(50; "Requires Materials"; Boolean)
        {
            Caption = 'Requires Materials';
            ToolTip = 'Specifies whether this step requires specific materials to be prepared.';
        }
        field(51; "Quality Check Required"; Boolean)
        {
            Caption = 'Quality Check Required';
            ToolTip = 'Specifies whether a quality check is required after completing this step.';
        }
    }

    keys
    {
        key(PK; "Template Code", "Step No.")
        {
            Clustered = true;
        }
    }
}
