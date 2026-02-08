namespace Nubimancy.CaravanFestival.Profitability;

table 52020 RouteProfitability
{
    Caption = 'Route Profitability';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this profitability record.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route this profitability analysis applies to.';
            DataClassification = CustomerContent;
        }
        field(20; PeriodStartDate; Date)
        {
            Caption = 'Period Start Date';
            ToolTip = 'Specifies the start date of the analysis period.';
            DataClassification = CustomerContent;
        }
        field(21; PeriodEndDate; Date)
        {
            Caption = 'Period End Date';
            ToolTip = 'Specifies the end date of the analysis period.';
            DataClassification = CustomerContent;
        }
        field(30; Revenue; Decimal)
        {
            Caption = 'Revenue';
            ToolTip = 'Specifies the total revenue generated on this route during the period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(31; TotalCost; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total cost for this route during the period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(32; Profit; Decimal)
        {
            Caption = 'Profit';
            ToolTip = 'Specifies the calculated profit (Revenue - Total Cost).';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(33; ProfitabilityPct; Decimal)
        {
            Caption = 'Profitability %';
            ToolTip = 'Specifies the profitability percentage (Profit / Revenue * 100).';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(40; BaseCost; Decimal)
        {
            Caption = 'Base Cost';
            ToolTip = 'Specifies the base shipping cost before multipliers.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(41; DifficultyMultiplier; Decimal)
        {
            Caption = 'Difficulty Multiplier';
            ToolTip = 'Specifies the route difficulty multiplier applied to base cost.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 4;
            InitValue = 1;
        }
        field(42; PortalFee; Decimal)
        {
            Caption = 'Portal Fee';
            ToolTip = 'Specifies portal transportation fees if applicable.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(43; PreservationCost; Decimal)
        {
            Caption = 'Preservation Cost';
            ToolTip = 'Specifies the cost of preserving goods during transit.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(44; HazardPremium; Decimal)
        {
            Caption = 'Hazard Premium';
            ToolTip = 'Specifies the captain hazard premium for dangerous routes.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(45; CustomsFees; Decimal)
        {
            Caption = 'Customs Fees';
            ToolTip = 'Specifies customs fees for border crossings on this route.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(50; CalculationDate; Date)
        {
            Caption = 'Calculation Date';
            ToolTip = 'Specifies when this profitability was last calculated.';
            DataClassification = CustomerContent;
        }
        field(60; IsPortalRoute; Boolean)
        {
            Caption = 'Is Portal Route';
            ToolTip = 'Specifies whether this route uses portal transportation.';
            DataClassification = CustomerContent;
        }
        field(70; TrendDirection; Option)
        {
            Caption = 'Trend Direction';
            ToolTip = 'Specifies the profitability trend direction over the rolling window.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Improving,Stable,Declining;
            OptionCaption = ' ,Improving,Stable,Declining';
        }
        field(71; PreviousPeriodPct; Decimal)
        {
            Caption = 'Previous Period %';
            ToolTip = 'Specifies the profitability percentage from the previous period.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(RouteKey; "Route Code", "Period Start Date")
        {
        }
        key(ProfitKey; "Profitability Pct")
        {
        }
        key(CalcDate; "Calculation Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Route Code", "Profitability Pct", "Period Start Date")
        {
        }
    }
}
