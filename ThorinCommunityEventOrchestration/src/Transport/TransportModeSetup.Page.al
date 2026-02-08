namespace Nubimancy.CommunityEvent.Transport;

using Nubimancy.CommunityEvent.Transport;

page 64000 "Transport Mode Setup"
{
    Caption = 'Transport Mode Setup';
    PageType = List;
    AboutTitle = 'About Transport Modes';
    AboutText = 'Configure transport modes for ale delivery including cost per mile, capacity, preservation capability, and weather dependencies. Supports multi-modal route planning for optimal event supply logistics.';
    SourceTable = TransportMode;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Mode Type"; Rec."Mode Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of transport mode.';
                }
                field("Cost per Mile"; Rec."Cost per Mile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per mile.';
                }
                field("Average Speed (MPH)"; Rec."Average Speed (MPH)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the average speed in miles per hour.';
                }
                field("Capacity (Barrels)"; Rec."Capacity (Barrels)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum barrel capacity.';
                }
                field("Preservation Capability"; Rec."Preservation Capability")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation effectiveness rating.';
                }
                field("Weather Dependent"; Rec."Weather Dependent")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if weather affects this mode.';
                }
                field("Security Level"; Rec."Security Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the security level.';
                }
            }
        }
    }
}
