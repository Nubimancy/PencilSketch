namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54022 EventSecurityPlan
{
    Caption = 'Event Security Plan';
    DataClassification = CustomerContent;
    DrillDownPageId = "Event Security Plan Card";
    LookupPageId = "Event Security Plan Card";

    fields
    {
        field(1; PlanNo.; Code[20])
        {
            Caption = 'Plan No.';
            ToolTip = 'Specifies the unique identifier for this event security plan.';
        }
        field(2; EventType; Option)
        {
            Caption = 'Event Type';
            OptionMembers = " ",Tournament,ExhibitionMatch,TrainingCamp,Other;
            OptionCaption = ' ,Tournament,Exhibition Match,Training Camp,Other';
            ToolTip = 'Specifies the type of event this security plan covers.';
        }
        field(3; EventNo.; Code[20])
        {
            Caption = 'Event No.';
            ToolTip = 'Specifies the event reference number (e.g., tournament number or exhibition match number).';
        }
        field(4; EventDescription; Text[100])
        {
            Caption = 'Event Description';
            ToolTip = 'Specifies a description of the event being secured.';
        }
        field(10; Venue; Text[100])
        {
            Caption = 'Venue';
            ToolTip = 'Specifies the venue where the event will take place.';
        }
        field(11; EventDate; Date)
        {
            Caption = 'Event Date';
            ToolTip = 'Specifies the date of the event.';
        }
        field(12; ExpectedAttendance; Integer)
        {
            Caption = 'Expected Attendance';
            MinValue = 0;
            ToolTip = 'Specifies the expected number of attendees at the event.';
        }
        field(20; ThreatLevel; Enum EventThreatLevel)
        {
            Caption = 'Threat Level';
            ToolTip = 'Specifies the assessed threat level for this event (Routine, Elevated, High, Critical).';
        }
        field(30; LeadSecurityOfficer; Text[100])
        {
            Caption = 'Lead Security Officer';
            ToolTip = 'Specifies the name of the lead security officer responsible for this plan.';
        }
        field(31; LeadSecurityOfficerNo.; Code[20])
        {
            Caption = 'Lead Security Officer No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the lead security officer.';
        }
        field(32; EmergencyContact; Text[100])
        {
            Caption = 'Emergency Contact';
            ToolTip = 'Specifies the emergency contact name and details for this event.';
        }
        field(33; EmergencyContactPhone; Text[30])
        {
            Caption = 'Emergency Contact Phone';
            ToolTip = 'Specifies the emergency contact phone number.';
        }
        field(40; SecurityBriefingNotes; Text[250])
        {
            Caption = 'Security Briefing Notes';
            ToolTip = 'Specifies the key security briefing points and protocols for this event.';
        }
        field(41; EscalationProcedure; Text[250])
        {
            Caption = 'Escalation Procedure';
            ToolTip = 'Specifies the escalation procedure if the threat level increases during the event.';
        }
        field(50; Approved; Boolean)
        {
            Caption = 'Approved';
            ToolTip = 'Specifies whether this security plan has been formally approved.';
        }
        field(51; ApprovalDate; Date)
        {
            Caption = 'Approval Date';
            ToolTip = 'Specifies the date this security plan was approved.';
        }
        field(52; ApprovedBy; Text[100])
        {
            Caption = 'Approved By';
            ToolTip = 'Specifies the name of the person who approved this security plan.';
        }
        field(53; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Draft,PendingApproval,Approved,Executed,Cancelled;
            OptionCaption = 'Draft,Pending Approval,Approved,Executed,Cancelled';
            ToolTip = 'Specifies the current status of this event security plan.';
        }
        field(60; GuardCount; Integer)
        {
            Caption = 'Guard Count';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = count(SecurityGuardAssignment where(PlanNo. = field(PlanNo.)));
            ToolTip = 'Specifies the number of guards assigned to this security plan.';
        }
    }

    keys
    {
        key(PK; PlanNo.)
        {
            Clustered = true;
        }
        key(EventKey; EventType, EventNo.)
        {
        }
        key(DateKey; EventDate)
        {
        }
        key(ThreatKey; ThreatLevel, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; PlanNo., EventDescription, Venue, EventDate, ThreatLevel, Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if PlanNo. = '' then
            PlanNo. := NoSeriesMgt.GetNextNo('EVSEC', WorkDate(), true);
        if EventDate = 0D then
            EventDate := WorkDate();
    end;

    trigger OnModify()
    begin
        // Sync Approved flag with Status
        if Approved and (Status = Status::PendingApproval) then begin
            Status := Status::Approved;
            if ApprovalDate = 0D then
                ApprovalDate := WorkDate();
        end;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
