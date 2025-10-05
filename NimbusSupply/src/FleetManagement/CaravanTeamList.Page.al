namespace Nimbus.Supply.FleetManagement;

/// <summary>
/// List page for Caravan Teams
/// </summary>
page 81020 CaravanTeamList
{
    Caption = 'Caravan Teams';
    PageType = List;
    SourceTable = CaravanTeam;
    CardPageId = CaravanTeamCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(CaptainName; Rec.CaptainName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the captain name.';
                }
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the team status.';
                }
                field(CurrentLocationCode; Rec.CurrentLocationCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current location.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this team is blocked.';
                }
            }
        }
    }
}
