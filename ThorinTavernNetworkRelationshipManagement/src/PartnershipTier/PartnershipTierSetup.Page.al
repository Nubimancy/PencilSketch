namespace Nubimancy.TavernNetwork.PartnershipTier;

page 63010 "Partnership Tier Setup"
{
    ApplicationArea = All;
    Caption = 'Partnership Tier Setup';
    PageType = List;
    AboutTitle = 'About Partnership Tiers';
    AboutText = 'Configure partnership tier criteria including barrel volume thresholds, payment requirements, satisfaction ratings, delivery priority, discounts, and exclusive benefits for tavern network management.';
    SourceTable = "Partnership Tier";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Partnership Level"; Rec."Partnership Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the partnership level.';
                }
                field("Min. Annual Barrels"; Rec."Min. Annual Barrels")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum annual barrel volume required.';
                }
                field("Max. Annual Barrels"; Rec."Max. Annual Barrels")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum annual barrel volume for this tier.';
                }
                field("Min. Payment On-Time Pct."; Rec."Min. Payment On-Time Pct.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum on-time payment percentage required.';
                }
                field("Min. Satisfaction Rating"; Rec."Min. Satisfaction Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum satisfaction rating required.';
                }
                field("Delivery Priority"; Rec."Delivery Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the delivery priority level.';
                }
                field("Discount Percentage"; Rec."Discount Percentage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discount percentage for this tier.';
                }
                field("Grace Period Days"; Rec."Grace Period Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the grace period days before demotion.';
                }
                field("Exclusive Ale Access"; Rec."Exclusive Ale Access")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier has exclusive ale access.';
                }
                field("Event Invitations"; Rec."Event Invitations")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier receives event invitations.';
                }
                field("Promotional Support"; Rec."Promotional Support")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier receives promotional support.';
                }
                field("Curated Selection Service"; Rec."Curated Selection Service")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this tier receives curation service.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EvaluateAllTaverns)
            {
                ApplicationArea = All;
                Caption = 'Evaluate All Taverns';
                Image = Recalculate;
                ToolTip = 'Run the tier evaluation engine for all taverns in the network.';

                trigger OnAction()
                var
                    TierEngine: Codeunit "Tier Evaluation Engine";
                begin
                    TierEngine.EvaluateAllTaverns();
                    Message(EvaluationCompleteMsg);
                end;
            }
        }
    }

    var
        EvaluationCompleteMsg: Label 'Tier evaluation completed for all taverns.';
}
