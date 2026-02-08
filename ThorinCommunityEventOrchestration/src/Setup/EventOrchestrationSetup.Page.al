namespace Nubimancy.CommunityEvent.Setup;

page 64099 "Event Orchestration Setup"
{
    Caption = 'Event Orchestration Setup';
    PageType = Card;
    SourceTable = "Event Orchestration Setup";
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(EventStaging)
            {
                Caption = 'Event Staging Configuration';
                field("Tournament Staging Days"; Rec."Tournament Staging Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days before a tournament event to stage supplies.';
                }
                field("Festival Staging Days"; Rec."Festival Staging Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days before a festival event to stage supplies.';
                }
                field("Diplomatic Staging Days"; Rec."Diplomatic Staging Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days before a diplomatic event to stage supplies.';
                }
                field("Default Staging Days"; Rec."Default Staging Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default number of days before an event to stage supplies.';
                }
            }
            group(CostConfiguration)
            {
                Caption = 'Cost Configuration';
                field("Transport Cost per Barrel"; Rec."Transport Cost per Barrel")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated transport cost per barrel for event deliveries.';
                }
                field("Breakage Cost per Barrel"; Rec."Breakage Cost per Barrel")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated cost per broken barrel.';
                }
                field("Staging Cost per Day"; Rec."Staging Cost per Day")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated cost per day for staging barrels.';
                }
                field("Default Unit Price"; Rec."Default Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default unit price for event supply deliveries.';
                }
            }
            group(ConvoyConfiguration)
            {
                Caption = 'Convoy Configuration';
                field("Convoy Proposal Lead Days"; Rec."Convoy Proposal Lead Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of days in advance to propose a new convoy.';
                }
                field("Security Split %"; Rec."Security Split %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the percentage split for security costs (typically 50% for equal split).';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;
    end;
}
