namespace Nubimancy.MultiHabitat.Warden;

using Nubimancy.MultiHabitat.Emergency;

table 58007 WardenMission
{
    Caption = 'Warden Mission';
    DataClassification = CustomerContent;

    fields
    {
        field(1; MissionNo.; Code[20])
        {
            Caption = 'Mission No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique mission number.';
        }
        field(2; MissionName; Text[100])
        {
            Caption = 'Mission Name';
            ToolTip = 'Specifies the name of this mission.';
        }
        field(3; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this mission.';
        }
        field(10; TerritoryCode; Code[20])
        {
            Caption = 'Territory Code';
            TableRelation = "Warden Territory".Code;
            ToolTip = 'Specifies the territory for this mission.';
        }
        field(11; MissionType; Enum "Mission Type")
        {
            Caption = 'Mission Type';
            ToolTip = 'Specifies the type of mission.';
        }
        field(12; MissionStatus; Enum "Mission Status")
        {
            Caption = 'Mission Status';
            ToolTip = 'Specifies the current status of this mission.';
        }
        field(20; AssignedWardenCode; Code[20])
        {
            Caption = 'Assigned Warden Code';
            ToolTip = 'Specifies the guild member code of the assigned Warden.';
        }
        field(21; AssignedWardenName; Text[100])
        {
            Caption = 'Assigned Warden Name';
            ToolTip = 'Specifies the name of the assigned Warden.';
        }
        field(30; PlannedStartDate; Date)
        {
            Caption = 'Planned Start Date';
            ToolTip = 'Specifies the planned start date.';
        }
        field(31; PlannedEndDate; Date)
        {
            Caption = 'Planned End Date';
            ToolTip = 'Specifies the planned end date.';
        }
        field(32; ActualStartDate; Date)
        {
            Caption = 'Actual Start Date';
            ToolTip = 'Specifies the actual start date.';
        }
        field(33; ActualEndDate; Date)
        {
            Caption = 'Actual End Date';
            ToolTip = 'Specifies the actual end date.';
        }
        field(40; BriefingNotes; Text[250])
        {
            Caption = 'Briefing Notes';
            ToolTip = 'Specifies the mission briefing notes.';
        }
        field(41; FieldReport; Text[250])
        {
            Caption = 'Field Report';
            ToolTip = 'Specifies the field report from mission execution.';
        }
        field(42; DebriefNotes; Text[250])
        {
            Caption = 'Debrief Notes';
            ToolTip = 'Specifies the mission debrief notes.';
        }
        field(50; CollectionTarget; Text[100])
        {
            Caption = 'Collection Target';
            ToolTip = 'Specifies the target species or materials for collection missions.';
        }
        field(51; PlannedQuantity; Integer)
        {
            Caption = 'Planned Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the planned collection quantity.';
        }
        field(52; ActualQuantity; Integer)
        {
            Caption = 'Actual Quantity';
            MinValue = 0;
            ToolTip = 'Specifies the actual collected quantity.';
        }
        field(60; ComplianceValidated; Boolean)
        {
            Caption = 'Compliance Validated';
            Editable = false;
            ToolTip = 'Specifies whether mission compliance has been validated against sustainability quotas.';
        }
        field(61; ComplianceNotes; Text[250])
        {
            Caption = 'Compliance Notes';
            ToolTip = 'Specifies any compliance validation notes.';
        }
        field(70; SafetyIncidents; Integer)
        {
            Caption = 'Safety Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of safety incidents during this mission.';
        }
        field(71; EthicalComplianceScore; Decimal)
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

    trigger OnInsert()
    var
        Notifier: Codeunit EmergencyAlertNotifier;
    begin
        Notifier.NotifyEmergencyMission(Rec);
    end;
}
