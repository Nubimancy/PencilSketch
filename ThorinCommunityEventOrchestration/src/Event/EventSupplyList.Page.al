namespace Nubimancy.CommunityEvent.Event;

using Nubimancy.CommunityEvent.Event;

page 64021 "Event Supply List"
{
    Caption = 'Event Supply Contracts';
    PageType = List;
    AboutTitle = 'About Event Supply Contracts';
    AboutText = 'View and manage ale supply contracts for community events. Track contract status, event details, barrel volumes, and profitability across Thorin''s event supply operations.';
    SourceTable = "Event Supply Contract";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Event Supply Management";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Contract No."; Rec."Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract number.';
                }
                field("Event Name"; Rec."Event Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event name.';
                }
                field("Event Type"; Rec."Event Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event type.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field("Event Date"; Rec."Event Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event date.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer.';
                }
                field("Total Barrels Contracted"; Rec."Total Barrels Contracted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies barrels contracted.';
                }
                field("Contract Amount"; Rec."Contract Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract amount.';
                }
                field(Profitability; Rec.Profitability)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies profitability.';
                }
            }
        }
    }
}
