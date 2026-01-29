namespace Nubimancy.CaravanFestival.Profitability;

using Nubimancy.CaravanFestival.MarketAnalysis;

table 52021 "Route Cost Component"
{
    Caption = 'Route Cost Component';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number.';
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(10; "Route Profitability Entry No."; Integer)
        {
            Caption = 'Route Profitability Entry No.';
            ToolTip = 'Specifies the parent route profitability entry.';
            DataClassification = CustomerContent;
            TableRelation = "Route Profitability"."Entry No.";
        }
        field(11; "Route Code"; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route this cost component belongs to.';
            DataClassification = CustomerContent;
        }
        field(20; "Component Type"; Enum "Cost Component Type")
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of cost component.';
            DataClassification = CustomerContent;
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this cost component.';
            DataClassification = CustomerContent;
        }
        field(40; Amount; Decimal)
        {
            Caption = 'Amount';
            ToolTip = 'Specifies the cost amount for this component.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 5;
        }
        field(50; "Cost Pct of Total"; Decimal)
        {
            Caption = 'Cost % of Total';
            ToolTip = 'Specifies this component as a percentage of total route cost.';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(60; "Calculation Date"; Date)
        {
            Caption = 'Calculation Date';
            ToolTip = 'Specifies when this cost was calculated.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ProfitEntry; "Route Profitability Entry No.", "Component Type")
        {
        }
        key(RouteKey; "Route Code", "Component Type")
        {
        }
    }
}
