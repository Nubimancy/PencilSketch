namespace Nubimancy.Manufacturing.Production;

tableextension 83021 NubimancyProd.OrderRouting extends "Prod. Order Routing Line"
{
    fields
    {
        field(83020; NIMActualRunTime; Decimal)
        {
            Caption = 'Actual Run Time';
            ToolTip = 'Specifies the actual run time for this routing line operation.';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 5;
        }
        field(83021; NIMQualityGateRequired; Boolean)
        {
            Caption = 'Quality Gate Required';
            ToolTip = 'Specifies whether a quality gate is required before proceeding to the next operation.';
            DataClassification = CustomerContent;
        }
        field(83022; NIMQualityGatePassed; Boolean)
        {
            Caption = 'Quality Gate Passed';
            ToolTip = 'Specifies whether the quality gate has been passed for this routing line.';
            DataClassification = CustomerContent;
        }
    }
}
