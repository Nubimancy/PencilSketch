namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.TavernNetwork.TavernProfile;

table 63004 CaskwardenPerformanceRecord
{
    Caption = 'Caskwarden Performance Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this performance record.';
        }
        field(2; ResourceNo.; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Caskwarden resource number.';
        }
        field(3; PeriodStartDate; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the performance measurement period.';
        }
        field(4; PeriodEndDate; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the performance measurement period.';
        }
        field(10; DeliveryQualityPct.; Decimal)
        {
            Caption = 'Delivery Quality %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the percentage of deliveries meeting quality standards.';
        }
        field(11; InventoryAccuracyPct.; Decimal)
        {
            Caption = 'Inventory Accuracy %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the inventory accuracy percentage for the hub.';
        }
        field(12; SatisfactionScore; Decimal)
        {
            Caption = 'Satisfaction Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the average tavern satisfaction score for the hub.';
        }
        field(13; On-TimeDeliveryPct.; Decimal)
        {
            Caption = 'On-Time Delivery %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the percentage of deliveries completed on time.';
        }
        field(20; Revenuevs.BudgetPct.; Decimal)
        {
            Caption = 'Revenue vs. Budget %';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the hub revenue performance versus budget.';
        }
        field(21; TavernGrowthCount; Integer)
        {
            Caption = 'Tavern Growth Count';
            ToolTip = 'Specifies the number of new tavern contracts acquired during the period.';
        }
        field(22; QualityIncidents; Integer)
        {
            Caption = 'Quality Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of quality incidents during the period.';
        }
        field(23; MajorIncidents; Integer)
        {
            Caption = 'Major Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of major quality incidents during the period.';
        }
        field(30; OverallScore; Decimal)
        {
            Caption = 'Overall Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the calculated overall performance score (0-100).';
        }
        field(31; Rating; Enum "Caskwarden Rating")
        {
            Caption = 'Rating';
            ToolTip = 'Specifies the performance rating (Exceptional >= 90, Strong >= 80, Satisfactory >= 70, Needs Improvement < 70).';
        }
        field(32; ReviewNotes; Text[250])
        {
            Caption = 'Review Notes';
            ToolTip = 'Specifies notes from the performance review.';
        }
        field(33; ImprovementGoals; Text[250])
        {
            Caption = 'Improvement Goals';
            ToolTip = 'Specifies improvement goals for the next period.';
        }
        field(34; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the hub location managed by this Caskwarden.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ResourcePeriod; "Resource No.", "Period Start Date")
        {
        }
        key(RatingKey; Rating, "Overall Score")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Resource No.", "Period Start Date", Rating, "Overall Score")
        {
        }
    }
}
