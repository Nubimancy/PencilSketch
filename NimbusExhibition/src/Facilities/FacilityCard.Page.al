namespace Nimbus.Exhibition.Facilities;

using Nimbus.Exhibition.Facilities;
using Nimbus.CoreFoundation.Cities.Management;

page 82021 FacilityCard
{
    Caption = 'Facility Card';
    PageType = Card;
    SourceTable = Facility;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                field(LocationCode; Rec.LocationCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the BC location code.';
                }
            }
            group(Capacity)
            {
                Caption = 'Capacity';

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
            }
            group(Characteristics)
            {
                Caption = 'Characteristics';

                field(EnvironmentType; Rec.EnvironmentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the environment type.';
                }
                field(ClimateControlled; Rec.ClimateControlled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if climate controlled.';
                }
                field(MagicalEnhanced; Rec.MagicalEnhanced)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if magically enhanced.';
                }
                field(UniqueCharacteristics; Rec.UniqueCharacteristics)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies unique characteristics.';
                    MultiLine = true;
                }
                field(HazardLevel; Rec.HazardLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the hazard level (0-10).';
                }
            }
            group(Financial)
            {
                Caption = 'Financial';

                field(MaintenanceCost; Rec.MaintenanceCost)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maintenance cost.';
                }
                field(RentalRate; Rec.RentalRate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rental rate.';
                }
            }
            group(Management)
            {
                Caption = 'Management';

                field(ManagerName; Rec.ManagerName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the manager name.';
                }
                field(ContactInformation; Rec.ContactInformation)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies contact information.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the facility is blocked.';
                }
                field(LastModifiedDateTime; Rec.LastModifiedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the record was last modified.';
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
    }
}
