namespace Nubimancy.MysticalRoute.Tracking;

using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Detailed shipment progress events for multi-dimensional delivery tracking.
/// Logs departed, portal transition, customs clearance, route change, arrived events.
/// </summary>
table 50004 "Tracking Event"
{
    Caption = 'Tracking Event';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this tracking event.';
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(10; "Transfer Order No."; Code[20])
        {
            Caption = 'Transfer Order No.';
            ToolTip = 'Specifies the transfer order associated with this tracking event.';
            DataClassification = CustomerContent;
        }
        field(11; "Tracking Reference"; Code[30])
        {
            Caption = 'Tracking Reference';
            ToolTip = 'Specifies the public tracking reference for customer visibility.';
            DataClassification = CustomerContent;
        }
        field(20; "Event Type"; Enum "Tracking Event Type")
        {
            Caption = 'Event Type';
            ToolTip = 'Specifies the type of tracking event.';
            DataClassification = CustomerContent;
        }
        field(30; "Event DateTime"; DateTime)
        {
            Caption = 'Event DateTime';
            ToolTip = 'Specifies the date and time when the event actually occurred.';
            DataClassification = CustomerContent;
        }
        field(31; "Recorded DateTime"; DateTime)
        {
            Caption = 'Recorded DateTime';
            ToolTip = 'Specifies the date and time when the event was recorded in the system.';
            DataClassification = CustomerContent;
        }
        field(40; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location where this event occurred.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(41; "Location Name"; Text[100])
        {
            Caption = 'Location Name';
            ToolTip = 'Specifies the name of the location where this event occurred.';
            DataClassification = CustomerContent;
        }
        field(42; "City Code"; Code[20])
        {
            Caption = 'City Code';
            ToolTip = 'Specifies the city where this event occurred.';
            DataClassification = CustomerContent;
        }
        field(50; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of this tracking event.';
            DataClassification = CustomerContent;
        }
        field(51; "Detail Notes"; Text[500])
        {
            Caption = 'Detail Notes';
            ToolTip = 'Specifies detailed notes about this tracking event.';
            DataClassification = CustomerContent;
        }
        field(60; "Route Code"; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route associated with this event.';
            DataClassification = CustomerContent;
        }
        field(61; "Segment No."; Integer)
        {
            Caption = 'Segment No.';
            ToolTip = 'Specifies the route segment associated with this event.';
            DataClassification = CustomerContent;
        }
        field(70; "Portal Service Code"; Code[20])
        {
            Caption = 'Portal Service Code';
            ToolTip = 'Specifies the portal service if this event involves portal transit.';
            DataClassification = CustomerContent;
        }
        field(80; "Previous Est. Arrival"; DateTime)
        {
            Caption = 'Previous Est. Arrival';
            ToolTip = 'Specifies the previous estimated arrival before this event.';
            DataClassification = CustomerContent;
        }
        field(81; "New Est. Arrival"; DateTime)
        {
            Caption = 'New Est. Arrival';
            ToolTip = 'Specifies the recalculated estimated arrival after this event.';
            DataClassification = CustomerContent;
        }
        field(90; "Customer Visible"; Boolean)
        {
            Caption = 'Customer Visible';
            ToolTip = 'Specifies whether this event is visible to the customer.';
            DataClassification = CustomerContent;
            InitValue = true;
        }
        field(91; "Signed Off By"; Text[100])
        {
            Caption = 'Signed Off By';
            ToolTip = 'Specifies the person who signed off on delivery confirmation.';
            DataClassification = CustomerContent;
        }
        field(92; "Sign-Off DateTime"; DateTime)
        {
            Caption = 'Sign-Off DateTime';
            ToolTip = 'Specifies the date and time of delivery sign-off.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(TransferKey; "Transfer Order No.", "Event DateTime")
        {
        }
        key(TrackingRefKey; "Tracking Reference", "Event DateTime")
        {
        }
        key(EventTypeKey; "Event Type")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Event Type", "Event DateTime", Description)
        {
        }
    }
}
