namespace Nubimancy.MultiPlanar.Foundation;

using Microsoft.Manufacturing.WorkCenter;

tableextension 59000 "Work Center Ext." extends "Work Center"
{
    fields
    {
        field(59000; "Time Acceleration Ratio"; Decimal)
        {
            Caption = 'Time Acceleration Ratio';
            ToolTip = 'Specifies the time acceleration ratio for this work center when used as a dimensional workshop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 1 : 2;
        }
        field(59001; "Dimensional Status"; Enum "Dimensional Status")
        {
            Caption = 'Dimensional Status';
            ToolTip = 'Specifies the dimensional status of this work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59002; "Last Dimensional Safety Check"; Date)
        {
            Caption = 'Last Dimensional Safety Check';
            ToolTip = 'Specifies the date of the last dimensional safety check.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59003; "Dimensional Work Center Code"; Code[20])
        {
            Caption = 'Dimensional Work Center Code';
            ToolTip = 'Specifies the linked dimensional work center.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
    }
}
