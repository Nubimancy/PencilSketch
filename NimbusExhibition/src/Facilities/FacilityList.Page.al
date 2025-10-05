namespace Nimbus.Exhibition.Facilities;

using Nimbus.Exhibition.Facilities;

page 82020 FacilityList
{
    Caption = 'Facilities';
    PageType = List;
    SourceTable = Facility;
    CardPageId = FacilityCard;
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the facility code.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the facility name.';
                }
                field(FacilityType; Rec.FacilityType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of facility.';
                }
                field(CityCode; Rec.CityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city code.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the facility capacity.';
                }
                field(SpectatorCapacity; Rec.SpectatorCapacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the spectator capacity.';
                }
                field(HazardLevel; Rec.HazardLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hazard level (0-10).';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the facility is blocked.';
                }
            }
        }
        area(FactBoxes)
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

    actions
    {
        area(Processing)
        {
            action(Schedule)
            {
                ApplicationArea = All;
                Caption = 'Schedule';
                Image = Calendar;
                RunObject = page FacilityScheduleList;
                RunPageLink = FacilityCode = field(Code);
                ToolTip = 'View facility schedule and bookings.';
            }
        }
        area(Navigation)
        {
            action(Statistics)
            {
                ApplicationArea = All;
                Caption = 'Statistics';
                Image = Statistics;
                ToolTip = 'View statistics for this facility.';
            }
        }
    }
}
