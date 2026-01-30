namespace Nubimancy.MultiPlanar.Scheduling;

using Microsoft.Manufacturing.Document;
using Nubimancy.MultiPlanar.Foundation;

tableextension 59001 "Production Order Ext." extends "Production Order"
{
    fields
    {
        field(59000; "Dimensional Work Center Code"; Code[20])
        {
            Caption = 'Dimensional Work Center Code';
            ToolTip = 'Specifies the dimensional work center used for this production order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(59001; "Real World Delivery Date"; Date)
        {
            Caption = 'Real World Delivery Date';
            ToolTip = 'Specifies the expected delivery date in real-world time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59002; "Pocket Dim. Completion Date"; Date)
        {
            Caption = 'Pocket Dimension Completion Date';
            ToolTip = 'Specifies the completion date in pocket dimension time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59003; "Uses Temporal Acceleration"; Boolean)
        {
            Caption = 'Uses Temporal Acceleration';
            ToolTip = 'Specifies whether this production order uses temporal acceleration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
