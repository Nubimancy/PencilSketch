namespace Nubimancy.MysticalRoute.Integration;

using Nubimancy.MysticalRoute.Portal;
using Nubimancy.MysticalRoute.Tracking;
using Nubimancy.MysticalRoute.Geographic;

/// <summary>
/// Activities cue for the Route Planning Role Center.
/// </summary>
page 50011 "Route Planning Activities"
{
    ApplicationArea = All;
    Caption = 'Route Planning Activities';
    PageType = CardPart;

    layout
    {
        area(Content)
        {
            cuegroup(PortalStatus)
            {
                Caption = 'Portal Services';

                field(ActivePortals; ActivePortalCount)
                {
                    ApplicationArea = All;
                    Caption = 'Active Portals';
                    ToolTip = 'Number of active portal services.';

                    trigger OnDrillDown()
                    var
                        PortalService: Record "Portal Service";
                    begin
                        PortalService.SetRange(Status, "Portal Service Status"::Active);
                        Page.Run(Page::"Portal Service List", PortalService);
                    end;
                }
                field(PendingReservations; PendingReservationCount)
                {
                    ApplicationArea = All;
                    Caption = 'Pending Reservations';
                    ToolTip = 'Number of pending portal reservations.';

                    trigger OnDrillDown()
                    var
                        PortalReservation: Record "Portal Reservation";
                    begin
                        PortalReservation.SetRange(Status, "Reservation Status"::Pending);
                        Page.Run(Page::"Portal Reservation List", PortalReservation);
                    end;
                }
                field(TodayReservations; TodayReservationCount)
                {
                    ApplicationArea = All;
                    Caption = 'Today''s Reservations';
                    ToolTip = 'Number of portal reservations for today.';
                }
            }
            cuegroup(LunarStatus)
            {
                Caption = 'Lunar Cycle';

                field(LunarWarning; LunarWarningText)
                {
                    ApplicationArea = All;
                    Caption = 'Lunar Status';
                    ToolTip = 'Current lunar cycle warning if applicable.';
                    Style = Attention;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        RefreshCues();
    end;

    var
        ActivePortalCount: Integer;
        PendingReservationCount: Integer;
        TodayReservationCount: Integer;
        LunarWarningText: Text;

    local procedure RefreshCues()
    var
        PortalService: Record "Portal Service";
        PortalReservation: Record "Portal Reservation";
        DifficultyEngine: Codeunit "Geographic Difficulty Engine";
    begin
        PortalService.SetRange(Status, "Portal Service Status"::Active);
        ActivePortalCount := PortalService.Count();

        PortalReservation.SetRange(Status, "Reservation Status"::Pending);
        PendingReservationCount := PortalReservation.Count();

        PortalReservation.Reset();
        PortalReservation.SetRange("Reservation Date", Today());
        PortalReservation.SetFilter(Status, '%1|%2',
            "Reservation Status"::Pending, "Reservation Status"::Confirmed);
        TodayReservationCount := PortalReservation.Count();

        LunarWarningText := DifficultyEngine.GetLunarWarningMessage(Today());
        if LunarWarningText = '' then
            LunarWarningText := 'No lunar warnings active';
    end;
}
