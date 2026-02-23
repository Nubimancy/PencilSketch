namespace Nubimancy.FighterProgression.SecurityConsulting;

table 54017 SecurityConsultingEngagement
{
    Caption = 'Security Consulting Engagement';
    DataClassification = CustomerContent;
    DrillDownPageId = "Security Consulting Engagement";
    LookupPageId = "Security Consulting Engagement";

    fields
    {
        field(1; EngagementNo.; Code[20])
        {
            Caption = 'Engagement No.';
            ToolTip = 'Specifies the unique identifier for this security consulting engagement.';
        }
        field(2; ClientNo.; Code[20])
        {
            Caption = 'Client No.';
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the client customer number for this engagement.';
        }
        field(3; ClientName; Text[100])
        {
            Caption = 'Client Name';
            ToolTip = 'Specifies the client name.';
            Editable = false;
        }
        field(10; ScopeDescription; Text[250])
        {
            Caption = 'Scope Description';
            ToolTip = 'Specifies the scope of the security consulting engagement.';
        }
        field(11; AssignedConsultant; Text[100])
        {
            Caption = 'Assigned Consultant';
            ToolTip = 'Specifies the name of the assigned security consultant.';
        }
        field(12; AssignedConsultantNo.; Code[20])
        {
            Caption = 'Assigned Consultant No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource number of the assigned consultant.';
        }
        field(20; ThreatAssessmentStatus; Option)
        {
            Caption = 'Threat Assessment Status';
            OptionMembers = " ",Pending,InProgress,Delivered,Reviewed;
            OptionCaption = ' ,Pending,In Progress,Delivered,Reviewed';
            ToolTip = 'Specifies the current status of the threat assessment for this engagement.';
        }
        field(30; BillableHours; Decimal)
        {
            Caption = 'Billable Hours';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the total billable hours logged for this engagement.';
        }
        field(31; HourlyRate; Decimal)
        {
            Caption = 'Hourly Rate';
            DecimalPlaces = 2;
            MinValue = 0;
            ToolTip = 'Specifies the agreed hourly rate for the engagement.';
        }
        field(32; CurrencyCode; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency.Code;
            ToolTip = 'Specifies the currency for billing.';
        }
        field(33; TotalAmount; Decimal)
        {
            Caption = 'Total Amount';
            DecimalPlaces = 2;
            Editable = false;
            ToolTip = 'Specifies the total billable amount (Billable Hours x Hourly Rate).';
        }
        field(34; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
            ToolTip = 'Specifies whether this engagement has been invoiced to the client.';
        }
        field(40; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies the engagement start date.';
        }
        field(41; EndDate; Date)
        {
            Caption = 'End Date';
            ToolTip = 'Specifies the engagement end date.';
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = Open,InProgress,Completed,Cancelled;
            OptionCaption = 'Open,In Progress,Completed,Cancelled';
            ToolTip = 'Specifies the overall status of the consulting engagement.';
        }
        field(51; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes for this engagement.';
        }
    }

    keys
    {
        key(PK; EngagementNo.)
        {
            Clustered = true;
        }
        key(ClientKey; ClientNo., Status)
        {
        }
        key(StatusKey; Status, StartDate)
        {
        }
        key(ConsultantKey; AssignedConsultantNo.)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; EngagementNo., ClientName, AssignedConsultant, Status, ThreatAssessmentStatus)
        {
        }
    }

    trigger OnInsert()
    begin
        if EngagementNo. = '' then
            EngagementNo. := NoSeriesMgt.GetNextNo('SECENG', WorkDate(), true);
        if StartDate = 0D then
            StartDate := WorkDate();
    end;

    trigger OnModify()
    begin
        RecalcTotalAmount();
    end;

    procedure RecalcTotalAmount()
    begin
        TotalAmount := BillableHours * HourlyRate;
    end;

    var
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
