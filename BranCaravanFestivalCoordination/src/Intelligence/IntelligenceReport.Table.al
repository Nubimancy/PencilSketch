namespace Nubimancy.CaravanFestival.Intelligence;

table 52061 IntelligenceReport
{
    Caption = 'Intelligence Report';
    DataClassification = CustomerContent;
    DrillDownPageId = "Intelligence Report Card";
    LookupPageId = "Intelligence Report Card";

    fields
    {
        field(1; ReportNo; Code[20])
        {
            Caption = 'Report No.';
            ToolTip = 'Specifies the unique identifier for this intelligence report.';
            DataClassification = CustomerContent;
        }
        field(10; SubscriptionNo; Code[20])
        {
            Caption = 'Subscription No.';
            ToolTip = 'Specifies the subscription this report was generated for.';
            DataClassification = CustomerContent;
            TableRelation = "Intelligence Subscription".SubscriptionNo;
        }
        field(20; ReportPeriodStart; Date)
        {
            Caption = 'Report Period Start';
            ToolTip = 'Specifies the start date of the analysis period covered by this report.';
            DataClassification = CustomerContent;
        }
        field(21; ReportPeriodEnd; Date)
        {
            Caption = 'Report Period End';
            ToolTip = 'Specifies the end date of the analysis period covered by this report.';
            DataClassification = CustomerContent;
        }
        field(30; GeneratedDate; Date)
        {
            Caption = 'Generated Date';
            ToolTip = 'Specifies when this report was generated.';
            DataClassification = CustomerContent;
        }
        field(40; Delivered; Boolean)
        {
            Caption = 'Delivered';
            ToolTip = 'Specifies whether this report has been delivered to the subscriber.';
            DataClassification = CustomerContent;
        }
        field(41; DeliveredDate; Date)
        {
            Caption = 'Delivered Date';
            ToolTip = 'Specifies when this report was delivered to the subscriber.';
            DataClassification = CustomerContent;
        }
        field(50; ReportContent; Blob)
        {
            Caption = 'Report Content';
            ToolTip = 'Stores the generated intelligence report content.';
            DataClassification = CustomerContent;
        }
        field(60; CitiesCovered; Text[500])
        {
            Caption = 'Cities Covered';
            ToolTip = 'Specifies which cities were analysed in this report.';
            DataClassification = CustomerContent;
        }
        field(70; RoutesCovered; Text[500])
        {
            Caption = 'Routes Covered';
            ToolTip = 'Specifies which routes were analysed in this report.';
            DataClassification = CustomerContent;
        }
        field(80; OpportunityCount; Integer)
        {
            Caption = 'Opportunity Count';
            ToolTip = 'Specifies the number of trade opportunities identified in this report period.';
            DataClassification = CustomerContent;
        }
        field(81; CompetitorCount; Integer)
        {
            Caption = 'Competitor Count';
            ToolTip = 'Specifies the number of competitors tracked in this report period.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; ReportNo)
        {
            Clustered = true;
        }
        key(SubscriptionKey; SubscriptionNo, GeneratedDate)
        {
        }
        key(PeriodKey; ReportPeriodStart, ReportPeriodEnd)
        {
        }
        key(DeliveredKey; Delivered, DeliveredDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ReportNo, SubscriptionNo, GeneratedDate, Delivered)
        {
        }
    }
}
