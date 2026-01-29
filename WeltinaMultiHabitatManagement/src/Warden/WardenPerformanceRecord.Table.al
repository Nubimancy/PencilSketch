namespace Nubimancy.MultiHabitat.Warden;

table 58008 "Warden Performance Record"
{
    Caption = 'Warden Performance Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number.';
        }
        field(2; "Warden Code"; Code[20])
        {
            Caption = 'Warden Code';
            NotBlank = true;
            ToolTip = 'Specifies the guild member code of the Warden.';
        }
        field(3; "Warden Name"; Text[100])
        {
            Caption = 'Warden Name';
            ToolTip = 'Specifies the Warden name.';
        }
        field(10; "Mission No."; Code[20])
        {
            Caption = 'Mission No.';
            TableRelation = "Warden Mission"."Mission No.";
            ToolTip = 'Specifies the mission this performance record relates to.';
        }
        field(11; "Mission Date"; Date)
        {
            Caption = 'Mission Date';
            ToolTip = 'Specifies the date of the mission.';
        }
        field(20; Outcome; Option)
        {
            Caption = 'Outcome';
            OptionMembers = " ",Successful,"Partial Success",Failed,Aborted;
            OptionCaption = ' ,Successful,Partial Success,Failed,Aborted';
            ToolTip = 'Specifies the mission outcome.';
        }
        field(30; "Safety Record"; Option)
        {
            Caption = 'Safety Record';
            OptionMembers = " ","No Incidents","Minor Incident","Major Incident";
            OptionCaption = ' ,No Incidents,Minor Incident,Major Incident';
            ToolTip = 'Specifies the safety record for this mission.';
        }
        field(31; "Ethical Compliance Score"; Decimal)
        {
            Caption = 'Ethical Compliance Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the ethical compliance score (0-100).';
        }
        field(32; "Compliance Fully Met"; Boolean)
        {
            Caption = 'Compliance Fully Met';
            ToolTip = 'Specifies whether all compliance requirements were fully met.';
        }
        field(40; "Performance Notes"; Text[250])
        {
            Caption = 'Performance Notes';
            ToolTip = 'Specifies notes about this performance record.';
        }
        field(50; "Territory Code"; Code[20])
        {
            Caption = 'Territory Code';
            TableRelation = "Warden Territory".Code;
            ToolTip = 'Specifies the territory where the mission took place.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(WardenKey; "Warden Code", "Mission Date")
        {
        }
        key(MissionKey; "Mission No.")
        {
        }
    }
}
