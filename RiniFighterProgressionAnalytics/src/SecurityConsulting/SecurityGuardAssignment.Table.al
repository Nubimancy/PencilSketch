namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54023 SecurityGuardAssignment
{
    Caption = 'Security Guard Assignment';
    DataClassification = CustomerContent;

    fields
    {
        field(1; PlanNo.; Code[20])
        {
            Caption = 'Plan No.';
            TableRelation = EventSecurityPlan.PlanNo.;
            ToolTip = 'Specifies the event security plan this assignment belongs to.';
        }
        field(2; LineNo.; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number within the security plan.';
        }
        field(3; GuardName; Text[100])
        {
            Caption = 'Guard Name';
            ToolTip = 'Specifies the name of the assigned guard.';
        }
        field(4; GuildMemberNo.; Code[20])
        {
            Caption = 'Guild Member No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the guild member assigned as guard.';
        }
        field(10; AssignedZone; Text[100])
        {
            Caption = 'Assigned Zone';
            ToolTip = 'Specifies the venue zone this guard is responsible for (e.g., Main Entrance, Arena Floor, VIP Area).';
        }
        field(11; ShiftStart; Time)
        {
            Caption = 'Shift Start';
            ToolTip = 'Specifies the start time of the guard s shift.';
        }
        field(12; ShiftEnd; Time)
        {
            Caption = 'Shift End';
            ToolTip = 'Specifies the end time of the guard s shift.';
        }
        field(20; Role; Option)
        {
            Caption = 'Role';
            OptionMembers = Guard,Supervisor,EmergencyResponse,Perimeter,VIPEscort;
            OptionCaption = 'Guard,Supervisor,Emergency Response,Perimeter,VIP Escort';
            ToolTip = 'Specifies the security role of this assignment.';
        }
        field(21; ClearedForHighThreat; Boolean)
        {
            Caption = 'Cleared for High Threat';
            ToolTip = 'Specifies whether this guard has clearance for high or critical threat events.';
        }
        field(30; CheckedIn; Boolean)
        {
            Caption = 'Checked In';
            ToolTip = 'Specifies whether this guard has checked in for their shift.';
        }
        field(31; CheckInTime; Time)
        {
            Caption = 'Check-In Time';
            ToolTip = 'Specifies the actual check-in time for this guard.';
        }
        field(40; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any additional notes about this guard assignment.';
        }
    }

    keys
    {
        key(PK; PlanNo., LineNo.)
        {
            Clustered = true;
        }
        key(GuardKey; GuildMemberNo.)
        {
        }
        key(ZoneKey; PlanNo., AssignedZone)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; PlanNo., LineNo., GuardName, AssignedZone, Role)
        {
        }
    }
}
