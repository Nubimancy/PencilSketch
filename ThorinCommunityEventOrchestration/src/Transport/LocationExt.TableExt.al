namespace Nubimancy.CommunityEvent.Transport;

using Microsoft.Inventory.Location;

tableextension 64002 LocationExt extends Location
{
    fields
    {
        field(64000; HasPortAccess; Boolean)
        {
            Caption = 'Has Port Access';
            ToolTip = 'Specifies if this location has port access for sea transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64001; HasPortalAccess; Boolean)
        {
            Caption = 'Has Portal Access';
            ToolTip = 'Specifies if this location has portal access for magical transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64002; HasRoadAccess; Boolean)
        {
            Caption = 'Has Road Access';
            ToolTip = 'Specifies if this location has road access for land transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64003; HasRiverAccess; Boolean)
        {
            Caption = 'Has River Access';
            ToolTip = 'Specifies if this location has river access for waterway transport.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(64004; HubType; Option)
        {
            Caption = 'Hub Type';
            ToolTip = 'Specifies the type of hub for distribution.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Maritime","Diplomatic","Commercial","Industrial","Magical";
            OptionCaption = ' ,Maritime,Diplomatic,Commercial,Industrial,Magical';
        }
    }
}
