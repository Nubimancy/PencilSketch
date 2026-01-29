namespace Nubimancy.SportsBroadcasting.Portal;

page 55021 "Portal Mage Services"
{
    Caption = 'Portal Mage Services';
    PageType = List;
    SourceTable = "Portal Mage Service";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(ServicesGroup)
            {
                field("Service Code"; Rec."Service Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this portal mage service.';
                }
                field("Mage Name"; Rec."Mage Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the portal mage.';
                }
                field("Service Provider"; Rec."Service Provider")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal service provider.';
                }
                field("Base City Code"; Rec."Base City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where this portal mage is based.';
                }
                field(Specialization; Rec.Specialization)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal mage specialization.';
                }
                field("Max Capacity per Portal"; Rec."Max Capacity per Portal")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum number of people per portal opening.';
                }
                field("Available Capacity"; Rec."Available Capacity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the remaining capacity available for bookings.';
                }
                field("Cost per Person"; Rec."Cost per Person")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per person for portal transport.';
                }
                field("Reliability Rating"; Rec."Reliability Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reliability rating.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this portal service.';
                }
                field("Peak Championship Approved"; Rec."Peak Championship Approved")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this mage is approved for Peak championship transport.';
                }
            }
        }
    }
}
