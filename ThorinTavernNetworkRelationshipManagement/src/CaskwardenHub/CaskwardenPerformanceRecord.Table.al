namespace Nubimancy.TavernNetwork.CaskwardenHub;

using Nubimancy.TavernNetwork.TavernProfile;

table 63004 "Caskwarden Performance Record"
{
    Caption = 'Caskwarden Performance Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this performance record.';
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Caskwarden resource number.';
        }
        field(3; "Period Start Date"; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the performance measurement period.';
        }
        field(4; "Period End Date"; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the performance measurement period.';
        }
        field(10; "Delivery Quality Pct."; Decimal)
        {
            Caption = 'Delivery Quality %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the percentage of deliveries meeting quality standards.';
        }
        field(11; "Inventory Accuracy Pct."; Decimal)
        {
            Caption = 'Inventory Accuracy %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the inventory accuracy percentage for the hub.';
        }
        field(12; "Satisfaction Score"; Decimal)
        {
            Caption = 'Satisfaction Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the average tavern satisfaction score for the hub.';
        }
        field(13; "On-Time Delivery Pct."; Decimal)
        {
            Caption = 'On-Time Delivery %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the percentage of deliveries completed on time.';
        }
        field(20; "Revenue vs. Budget Pct."; Decimal)
        {
            Caption = 'Revenue vs. Budget %';
            DecimalPlaces = 1;
            ToolTip = 'Specifies the hub revenue performance versus budget.';
        }
        field(21; "Tavern Growth Count"; Integer)
        {
            Caption = 'Tavern Growth Count';
            ToolTip = 'Specifies the number of new tavern contracts acquired during the period.';
        }
        field(22; "Quality Incidents"; Integer)
        {
            Caption = 'Quality Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of quality incidents during the period.';
        }
        field(23; "Major Incidents"; Integer)
        {
            Caption = 'Major Incidents';
            MinValue = 0;
            ToolTip = 'Specifies the number of major quality incidents during the period.';
        }
        field(30; "Overall Score"; Decimal)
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
        field(32; "Review Notes"; Text[250])
        {
            Caption = 'Review Notes';
            ToolTip = 'Specifies notes from the performance review.';
        }
        field(33; "Improvement Goals"; Text[250])
        {
            Caption = 'Improvement Goals';
            ToolTip = 'Specifies improvement goals for the next period.';
        }
        field(34; "Location Code"; Code[10])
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
