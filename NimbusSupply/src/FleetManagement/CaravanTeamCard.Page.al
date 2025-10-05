namespace Nimbus.Supply.FleetManagement;

/// <summary>
/// Card page for Caravan Team
/// </summary>
page 81021 CaravanTeamCard
{
    Caption = 'Caravan Team Card';
    PageType = Card;
    SourceTable = CaravanTeam;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the team code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the team name.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the team status.';
                }
            }
            group(Leadership)
            {
                Caption = 'Leadership';

                field(CaptainGuildCode; Rec.CaptainGuildCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain guild code.';
                }
                field(CaptainMemberNo; Rec.CaptainMemberNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain member number.';
                }
                field(CaptainName; Rec.CaptainName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain name.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

                field(WagonCount; Rec.WagonCount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of wagons.';
                }
                field(TotalCapacityWeight; Rec.TotalCapacityWeight)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total weight capacity.';
                }
                field(TotalCapacityVolume; Rec.TotalCapacityVolume)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total volume capacity.';
                }
            }
            group(CurrentAssignment)
            {
                Caption = 'Current Assignment';

                field(CurrentLocationCode; Rec.CurrentLocationCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location.';
                }
                field(CurrentRouteCode; Rec.CurrentRouteCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current route.';
                }
            }
            group(Capabilities)
            {
                Caption = 'Capabilities';

                field(SupportsClimateControl; Rec.SupportsClimateControl)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether climate control is supported.';
                }
                field(SupportsMagicalPreservation; Rec.SupportsMagicalPreservation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether magical preservation is supported.';
                }
                field(SupportsLiveCargo; Rec.SupportsLiveCargo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether live cargo is supported.';
                }
            }
            group(Status_Group)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this team is blocked.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}
