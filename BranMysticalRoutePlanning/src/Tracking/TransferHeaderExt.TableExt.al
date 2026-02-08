namespace Nubimancy.MysticalRoute.Tracking;

using Nubimancy.MysticalRoute.Geographic;
using Nubimancy.Supply.Setup;

/// <summary>
/// Extends the Transfer Header with route calculation fields, portal routing option, and tracking reference.
/// </summary>
tableextension 50002 TransferHeaderExt extends "Transfer Header"
{
    fields
    {
        field(50000; PTEPortalRouting; Boolean)
        {
            Caption = 'Portal Routing';
            ToolTip = 'Specifies whether this transfer uses portal routing instead of traditional routes.';
            DataClassification = CustomerContent;
        }
        field(50001; PTEPortalReservationNo.; Integer)
        {
            Caption = 'Portal Reservation No.';
            ToolTip = 'Specifies the portal reservation number if portal routing is used.';
            DataClassification = CustomerContent;
        }
        field(50002; PTETrackingReference; Code[30])
        {
            Caption = 'Tracking Reference';
            ToolTip = 'Specifies the public tracking reference for customer-facing visibility.';
            DataClassification = CustomerContent;
        }
        field(50003; PTERouteDifficultyScore; Integer)
        {
            Caption = 'Route Difficulty Score';
            ToolTip = 'Specifies the calculated difficulty score for the assigned route.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50004; PTELunarAdjustedDifficulty; Enum RouteDifficultyLevel)
        {
            Caption = 'Lunar Adjusted Difficulty';
            ToolTip = 'Specifies the route difficulty adjusted for lunar cycle dangers.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50005; PTELunarWarning; Text[250])
        {
            Caption = 'Lunar Warning';
            ToolTip = 'Specifies any lunar cycle warning for this transfer order.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50006; PTELastTrackingEvent; Enum "Tracking Event Type")
        {
            Caption = 'Last Tracking Event';
            ToolTip = 'Specifies the most recent tracking event type for this transfer.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50007; PTELastTrackingDateTime; DateTime)
        {
            Caption = 'Last Tracking DateTime';
            ToolTip = 'Specifies the date and time of the most recent tracking event.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50008; PTECurrentLocationCode; Code[10])
        {
            Caption = 'Current Location Code';
            ToolTip = 'Specifies the current location of the shipment based on tracking events.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50009; PTEEst.ArrivalDateTime; DateTime)
        {
            Caption = 'Est. Arrival DateTime';
            ToolTip = 'Specifies the estimated arrival date and time based on route progress.';
            DataClassification = CustomerContent;
        }
    }
}
