namespace Nubimancy.SportsBroadcasting.Portal;

page 55021 "Portal Mage Services"
{
    Caption = 'Portal Mage Services';
    PageType = List;
    AboutTitle = 'Browse Available Portal Transportation Providers';
    AboutText = 'View portal mage service providers with capacity, costs, reliability ratings, Peak championship approval status, and specialization for coordinating event transportation.';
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
                }
                field("Mage Name"; Rec."Mage Name")
                {
                    ApplicationArea = All;
                }
                field("Service Provider"; Rec."Service Provider")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the portal service provider.';
                }
                field("Base City Code"; Rec."Base City Code")
                {
                    ApplicationArea = All;
                }
                field(Specialization; Rec.Specialization)
                {
                    ApplicationArea = All;
                }
                field("Max Capacity per Portal"; Rec."Max Capacity per Portal")
                {
                    ApplicationArea = All;
                }
                field("Available Capacity"; Rec."Available Capacity")
                {
                    ApplicationArea = All;
                }
                field("Cost per Person"; Rec."Cost per Person")
                {
                    ApplicationArea = All;
                }
                field("Reliability Rating"; Rec."Reliability Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the reliability rating.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Peak Championship Approved"; Rec."Peak Championship Approved")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
