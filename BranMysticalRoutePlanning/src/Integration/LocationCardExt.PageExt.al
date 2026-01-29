namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.CoreFoundation.Geographic;

/// <summary>
/// Extends the Location Card page with realm metadata, geographic challenge, and portal accessibility.
/// </summary>
pageextension 50001 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addlast(General)
        {
            group(RealmInfo)
            {
                Caption = 'Realm & Geographic Data';

                field("Realm Code"; Rec."Realm Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm this location belongs to.';
                }
                field("Realm Name"; Rec."Realm Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm name.';
                }
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city associated with this location.';
                }
                field("Geographic Challenge Type"; Rec."Geographic Challenge Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the geographic challenge type.';
                }
                field("Elevation (m)"; Rec."Elevation (m)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the elevation in meters.';
                }
                field("Has Magical Barriers"; Rec."Has Magical Barriers")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether magical barriers affect access.';
                }
            }
            group(PortalAccess)
            {
                Caption = 'Portal Accessibility';

                field("Portal Accessible"; Rec."Portal Accessible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this location is portal accessible.';
                }
                field("Portal Gateway Code"; Rec."Portal Gateway Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal gateway code.';
                }
            }
        }
    }
}
