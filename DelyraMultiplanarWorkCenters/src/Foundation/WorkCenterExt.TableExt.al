namespace Nubimancy.MultiPlanar.Foundation;

using Microsoft.Manufacturing.WorkCenter;

tableextension 59000 WorkCenterExt. extends "Work Center"
{
    fields
    {
        field(59000; PTETimeAccelerationRatio; Decimal)
        {
            Caption = 'Time Acceleration Ratio';
            ToolTip = 'Specifies the time acceleration ratio for this work center when used as a dimensional workshop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 1 : 2;
        }
        field(59001; PTEDimensionalStatus; Enum "Dimensional Status")
        {
            Caption = 'Dimensional Status';
            ToolTip = 'Specifies the dimensional status of this work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59002; PTELastDimensionalSafetyCheck; Date)
        {
            Caption = 'Last Dimensional Safety Check';
            ToolTip = 'Specifies the date of the last dimensional safety check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59003; PTEDimensionalWorkCenterCode; Code[20])
        {
            Caption = 'Dimensional Work Center Code';
            ToolTip = 'Specifies the linked dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
    }
}
