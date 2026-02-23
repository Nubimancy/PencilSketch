namespace Nubimancy.CaravanFestival.Consulting;

table 52056 ConsultingDeliverable
{
    Caption = 'Consulting Deliverable';
    DataClassification = CustomerContent;

    fields
    {
        field(1; DeliverableNo; Code[20])
        {
            Caption = 'Deliverable No.';
            ToolTip = 'Specifies the unique identifier for this consulting deliverable.';
            DataClassification = CustomerContent;
        }
        field(10; EngagementNo; Code[20])
        {
            Caption = 'Engagement No.';
            ToolTip = 'Specifies the consulting engagement this deliverable belongs to.';
            DataClassification = CustomerContent;
            TableRelation = "Consulting Engagement".EngagementNo;
        }
        field(20; DeliverableType; Enum ConsultingEngagementType)
        {
            Caption = 'Deliverable Type';
            ToolTip = 'Specifies the type of deliverable packaged for the client.';
            DataClassification = CustomerContent;
        }
        field(30; ContentSummary; Text[500])
        {
            Caption = 'Content Summary';
            ToolTip = 'Specifies a summary of the cultural, commerce, or market data packaged in this deliverable.';
            DataClassification = CustomerContent;
        }
        field(40; DeliveryDate; Date)
        {
            Caption = 'Delivery Date';
            ToolTip = 'Specifies the date this deliverable was delivered to the client.';
            DataClassification = CustomerContent;
        }
        field(50; ClientAccepted; Boolean)
        {
            Caption = 'Client Accepted';
            ToolTip = 'Specifies whether the client has formally accepted this deliverable.';
            DataClassification = CustomerContent;
        }
        field(51; AcceptedDate; Date)
        {
            Caption = 'Accepted Date';
            ToolTip = 'Specifies when the client accepted this deliverable.';
            DataClassification = CustomerContent;
        }
        field(60; BillableHours; Decimal)
        {
            Caption = 'Billable Hours';
            ToolTip = 'Specifies the billable hours attributed to producing this deliverable.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
        }
        field(70; SourceCityCode; Code[20])
        {
            Caption = 'Source City Code';
            ToolTip = 'Specifies the city whose cultural or commerce data is featured in this deliverable.';
            DataClassification = CustomerContent;
        }
        field(80; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this deliverable.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; DeliverableNo)
        {
            Clustered = true;
        }
        key(EngagementKey; EngagementNo, DeliverableType)
        {
        }
        key(DeliveryKey; DeliveryDate, ClientAccepted)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; DeliverableNo, EngagementNo, DeliverableType, ClientAccepted)
        {
        }
    }
}
