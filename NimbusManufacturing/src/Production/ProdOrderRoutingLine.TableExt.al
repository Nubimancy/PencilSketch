namespace Nubimancy.Manufacturing.Production;

tableextension 83021 "Nubimancy Prod. Order Routing" extends "Prod. Order Routing Line"
{
    fields
    {
        field(83020; "Actual Run Time"; Decimal)
        {
            Caption = 'Actual Run Time';
            ToolTip = 'Specifies the actual run time for this routing line operation.';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 5;
        }
        field(83021; "Quality Gate Required"; Boolean)
        {
            Caption = 'Quality Gate Required';
            ToolTip = 'Specifies whether a quality gate is required before proceeding to the next operation.';
            DataClassification = CustomerContent;
        }
        field(83022; "Quality Gate Passed"; Boolean)
        {
            Caption = 'Quality Gate Passed';
            ToolTip = 'Specifies whether the quality gate has been passed for this routing line.';
            DataClassification = CustomerContent;
        }
    }
}
