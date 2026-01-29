namespace Nubimancy.MultiHabitat.Warden;

table 58007 "Warden Mission"
{
    Caption = 'Warden Mission';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Mission No."; Code[20])
        {
            Caption = 'Mission No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique mission number.';
        }
        field(2; "Mission Name"; Text[100])
        {
            Caption = 'Mission Name';
            ToolTip = 'Specifies the name of this mission.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this mission.';
        }
        field(10; "Territory Code"; Code[20])
        {
            Caption = 'Territory Code';
            TableRelation = "Warden Territory".Code;
            ToolTip = 'Specifies the territory for this mission.';
        }
        field(11; "Mission Type"; Enum "Mission Type")
        {
            Caption = 'Mission Type';
            ToolTip = 'Specifies the type of mission.';
        }
        field(12; "Mission Status"; Enum "Mission Status")
        {
            Caption = 'Mission Status';
            ToolTip = 'Specifies the current status of this mission.';
        }
        field(20; "Assigned Warden Code"; Code[20])
        {
            Caption = 'Assigned Warden Code';
            ToolTip = 'Specifies the guild member code of the assigned Warden.';
        }
        field(21; "Assigned Warden Name"; Text[100])
        {
            Caption = 'Assigned Warden Name';
            ToolTip = 'Specifies the name of the assigned Warden.';
        }
        field(30; "Planned Start Date"; Date)
        {
            Caption = 'Planned Start Date';
            ToolTip = 'Specifies the planned start date.';
        }
        field(31; "Planned End Date"; Date)
        {
            Caption = 'Planned End Date';
            ToolTip = 'Specifies the planned end date.';
        }
        field(32; "Actual Start Date"; Date)
        {
            Caption = 'Actual Start Date';
            ToolTip = 'Specifies the actual start date.';
        }
        field(33; "Actual End Date"; Date)
        {
            Caption = 'Actual End Date';
            ToolTip = 'Specifies the actual end date.';
        }
        field(40; "Briefing Notes"; Text[250])
        {
            Caption = 'Briefing Notes';
            ToolTip = 'Specifies the mission briefing notes.';
        }
        field(41; "Field Report"; Text[250])
        {
            Caption = 'Field Report';
            ToolTip = 'Specifies the field report from mission execution.';
        }
        field(42; "Debrief Notes"; Text[250])
        {
            Caption = 'Debrief Notes';
            ToolTip = 'Specifies the mission debrief notes.';
        }
        field(50; "Collection Target"; Text[100])
        {
            Caption = 'Collection Target';
            ToolTip = 'Specifies the target species or materials for collection missions.';
        }
        field(51; "Planned Quantity"; Integer)
        {
            Caption = 'Planned Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the planned collection quantity.';
        }
        field(52; "Actual Quantity"; Integer)
        {
            Caption = 'Actual Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the actual collected quantity.';
        }
        field(60; "Compliance Validated"; Boolean)
        {
            Caption = 'Compliance Validated';
            Editable = false;
            ToolTip = 'Specifies whether mission compliance has been validated against sustainability quotas.';
        }
        field(61; "Compliance Notes"; Text[250])
        {
            Caption = 'Compliance Notes';
            ToolTip = 'Specifies any compliance validation notes.';
        }
        field(70; "Safety Incidents"; Integer)
        {
            Caption = 'Safety Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of safety incidents during this mission.';
        }
        field(71; "Ethical Compliance Score"; Decimal)
        {
            Caption = 'Ethical Compliance Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the ethical compliance score for this mission (0-100).';
        }
    }

    keys
    {
        key(PK; "Mission No.")
        {
            Clustered = true;
        }
        key(TerritoryKey; "Territory Code", "Mission Status")
        {
        }
        key(WardenKey; "Assigned Warden Code")
        {
        }
        key(StatusKey; "Mission Status")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Mission No.", "Mission Name", "Mission Status")
        {
        }
    }
}
