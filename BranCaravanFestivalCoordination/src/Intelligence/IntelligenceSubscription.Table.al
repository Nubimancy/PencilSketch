namespace Nubimancy.CaravanFestival.Intelligence;

table 52060 IntelligenceSubscription
{
    Caption = 'Intelligence Subscription';
    DataClassification = CustomerContent;
    DrillDownPageId = "Intelligence Subscription Card";
    LookupPageId = "Intelligence Subscription Card";

    fields
    {
        field(1; SubscriptionNo; Code[20])
        {
            Caption = 'Subscription No.';
            ToolTip = 'Specifies the unique identifier for this intelligence subscription.';
            DataClassification = CustomerContent;
        }
        field(10; ClientNo; Code[20])
        {
            Caption = 'Client No.';
            ToolTip = 'Specifies the client subscribing to intelligence reports.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(20; SubscriptionTier; Enum IntelligenceSubscriptionTier)
        {
            Caption = 'Subscription Tier';
            ToolTip = 'Specifies the tier of intelligence subscription determining report depth and territory coverage.';
            DataClassification = CustomerContent;
        }
        field(30; TerritoryCoverage; Text[250])
        {
            Caption = 'Territory Coverage';
            ToolTip = 'Specifies the cities and regions covered by this subscription (comma-separated city codes).';
            DataClassification = CustomerContent;
        }
        field(40; StartDate; Date)
        {
            Caption = 'Start Date';
            ToolTip = 'Specifies when this subscription became active.';
            DataClassification = CustomerContent;
        }
        field(41; RenewalDate; Date)
        {
            Caption = 'Renewal Date';
            ToolTip = 'Specifies when this subscription is due for renewal.';
            DataClassification = CustomerContent;
        }
        field(50; Active; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether this subscription is currently active.';
            DataClassification = CustomerContent;
        }
        field(60; MonthlyFee; Decimal)
        {
            Caption = 'Monthly Fee';
            ToolTip = 'Specifies the recurring monthly fee for this subscription.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
            MinValue = 0;
        }
        field(70; ReportFrequencyDays; Integer)
        {
            Caption = 'Report Frequency (Days)';
            ToolTip = 'Specifies how often (in days) intelligence reports are generated for this subscriber.';
            DataClassification = CustomerContent;
            InitValue = 30;
            MinValue = 1;
        }
        field(80; LastReportDate; Date)
        {
            Caption = 'Last Report Date';
            ToolTip = 'Specifies the date the most recent report was generated.';
            DataClassification = CustomerContent;
        }
        field(90; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this subscription.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; SubscriptionNo)
        {
            Clustered = true;
        }
        key(ClientKey; ClientNo, Active)
        {
        }
        key(TierKey; SubscriptionTier, Active)
        {
        }
        key(RenewalKey; RenewalDate, Active)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; SubscriptionNo, ClientNo, SubscriptionTier, Active)
        {
        }
    }

    trigger OnInsert()
    begin
        if StartDate = 0D then
            StartDate := Today();
        if RenewalDate = 0D then
            RenewalDate := CalcDate('<+1Y>', Today());
        Active := true;
    end;
}
