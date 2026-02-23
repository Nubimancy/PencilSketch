namespace Nubimancy.CaravanFestival.Consulting;

table 52055 ConsultingEngagement
{
    Caption = 'Consulting Engagement';
    DataClassification = CustomerContent;
    DrillDownPageId = "Consulting Engagement Card";
    LookupPageId = "Consulting Engagement Card";

    fields
    {
        field(1; EngagementNo; Code[20])
        {
            Caption = 'Engagement No.';
            ToolTip = 'Specifies the unique identifier for this consulting engagement.';
            DataClassification = CustomerContent;
        }
        field(10; ClientNo; Code[20])
        {
            Caption = 'Client No.';
            ToolTip = 'Specifies the client receiving the consulting services.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(20; EngagementType; Enum ConsultingEngagementType)
        {
            Caption = 'Engagement Type';
            ToolTip = 'Specifies the type of cultural commerce consulting engagement.';
            DataClassification = CustomerContent;
        }
        field(30; AssignedConsultant; Text[100])
        {
            Caption = 'Assigned Consultant';
            ToolTip = 'Specifies the consultant responsible for this engagement.';
            DataClassification = CustomerContent;
        }
        field(40; Status; Enum ConsultingEngagementStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of the engagement.';
            DataClassification = CustomerContent;
        }
        field(50; TotalBillableHours; Decimal)
        {
            Caption = 'Total Billable Hours';
            ToolTip = 'Specifies the total number of billable hours logged for this engagement.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(51; HourlyRate; Decimal)
        {
            Caption = 'Hourly Rate';
            ToolTip = 'Specifies the agreed hourly billing rate for this engagement.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(52; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
            ToolTip = 'Specifies whether this engagement has been invoiced.';
            DataClassification = CustomerContent;
        }
        field(60; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies when the engagement began.';
            DataClassification = CustomerContent;
        }
        field(61; ExpectedEndDate; Date)
        {
            Caption = 'Expected End Date';
            ToolTip = 'Specifies the expected completion date.';
            DataClassification = CustomerContent;
        }
        field(62; CompletedDate; Date)
        {
            Caption = 'Completed Date';
            ToolTip = 'Specifies when the engagement was completed.';
            DataClassification = CustomerContent;
        }
        field(70; Description; Text[500])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the scope and objectives of this consulting engagement.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; EngagementNo)
        {
            Clustered = true;
        }
        key(ClientKey; ClientNo, Status)
        {
        }
        key(TypeKey; EngagementType, Status)
        {
        }
        key(DateKey; StartDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; EngagementNo, ClientNo, EngagementType, Status)
        {
        }
    }

    trigger OnInsert()
    begin
        if StartDate = 0D then
            StartDate := Today();
        if Status = Status::" " then
            Status := Status::Open;
    end;
}
