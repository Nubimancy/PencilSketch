namespace Nubimancy.MultiPlanar.Scheduling;

using Microsoft.Manufacturing.Document;
using Nubimancy.MultiPlanar.Foundation;

tableextension 59001 ProductionOrderExt. extends "Production Order"
{
    fields
    {
        field(59000; PTEDimensionalWorkCenterCode; Code[20])
        {
            Caption = 'Dimensional Work Center Code';
            ToolTip = 'Specifies the dimensional work center used for this production order.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Dimensional Work Center".Code;
        }
        field(59001; PTERealWorldDeliveryDate; Date)
        {
            Caption = 'Real World Delivery Date';
            ToolTip = 'Specifies the expected delivery date in real-world time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59002; PTEPocketDim.CompletionDate; Date)
        {
            Caption = 'Pocket Dimension Completion Date';
            ToolTip = 'Specifies the completion date in pocket dimension time.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59003; PTEUsesTemporalAcceleration; Boolean)
        {
            Caption = 'Uses Temporal Acceleration';
            ToolTip = 'Specifies whether this production order uses temporal acceleration.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
