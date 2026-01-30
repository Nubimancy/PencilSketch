namespace Nubimancy.TavernNetwork.AleboundCourier;

using Nubimancy.TavernNetwork.TavernProfile;

table 63005 "Courier Performance Record"
{
    Caption = 'Courier Performance Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            ToolTip = 'Specifies the unique entry number for this courier performance record.';
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the Alebound Courier resource number.';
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
        field(10; "On-Time Delivery Pct."; Decimal)
        {
            Caption = 'On-Time Delivery %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the percentage of deliveries completed on time.';
        }
        field(11; "Quality Verification Pct."; Decimal)
        {
            Caption = 'Quality Verification %';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the quality verification compliance rate.';
        }
        field(12; "Customer Feedback Score"; Decimal)
        {
            Caption = 'Customer Feedback Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 5;
            ToolTip = 'Specifies the average customer feedback score (0-5).';
        }
        field(13; "Deliveries Completed"; Integer)
        {
            Caption = 'Deliveries Completed';
            MinValue = 0;
            ToolTip = 'Specifies the total number of deliveries completed in the period.';
        }
        field(14; "Route Efficiency Score"; Decimal)
        {
            Caption = 'Route Efficiency Score';
            DecimalPlaces = 1;
            MinValue = 0;
            MaxValue = 100;
            ToolTip = 'Specifies the route efficiency score (0-100).';
        }
        field(20; "Base Compensation"; Decimal)
        {
            Caption = 'Base Compensation';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the base pay for the period.';
        }
        field(21; "Performance Bonus"; Decimal)
        {
            Caption = 'Performance Bonus';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the performance bonus earned for the period.';
        }
        field(22; "Hazard Pay"; Decimal)
        {
            Caption = 'Hazard Pay';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the hazard pay for difficult territory deliveries.';
        }
        field(23; "Total Compensation"; Decimal)
        {
            Caption = 'Total Compensation';
            DecimalPlaces = 2;
            ToolTip = 'Specifies the total compensation for the period.';
        }
        field(30; "Incidents Reported"; Integer)
        {
            Caption = 'Incidents Reported';
            MinValue = 0;
            ToolTip = 'Specifies the number of incidents reported during the period.';
        }
        field(31; "Shared Route Deliveries"; Integer)
        {
            Caption = 'Shared Route Deliveries';
            MinValue = 0;
            ToolTip = 'Specifies the number of deliveries on shared routes with Bran Caravan Captains.';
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
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Resource No.", "Period Start Date", "On-Time Delivery Pct.", "Customer Feedback Score")
        {
        }
    }
}
