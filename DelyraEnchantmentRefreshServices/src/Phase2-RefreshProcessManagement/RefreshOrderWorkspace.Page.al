namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;

page 60010 "Refresh Order Workspace"
{
    ApplicationArea = All;
    Caption = 'Refresh Order Workspace';
    PageType = Card;
    SourceTable = "Refresh Order";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique number for this refresh order.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this refresh order.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer who requested this refresh.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the customer.';
                }
                field("Service Item No."; Rec."Service Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the service item to be refreshed.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item being refreshed.';
                }
                field("Service Contract No."; Rec."Service Contract No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked service contract.';
                }
            }
            group(Enchantment)
            {
                Caption = 'Enchantment Details';

                field("Enchantment Type Code"; Rec."Enchantment Type Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type on the item.';
                }
                field("Refresh Method"; Rec."Refresh Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method selected.';
                }
                field("Template Code"; Rec."Template Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the process template being followed.';
                }
                field("Degradation Level"; Rec."Degradation Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation level at intake.';
                }
                field("Initial Effectiveness Pct"; Rec."Initial Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the effectiveness at intake.';
                }
                field("Final Effectiveness Pct"; Rec."Final Effectiveness Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the effectiveness after refresh.';
                }
            }
            group(Process)
            {
                Caption = 'Process Status';

                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status.';
                }
                field("Current Step No."; Rec."Current Step No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step number.';
                }
                field("Current Step Name"; Rec."Current Step Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step name.';
                    Style = Strong;
                }
                field("Step Started DateTime"; Rec."Step Started DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the current step started.';
                }
                field("Step Due DateTime"; Rec."Step Due DateTime")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the current step is due.';
                }
                field("Assigned Resource"; Rec."Assigned Resource")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned resource.';
                }
            }
            group(Scheduling)
            {
                Caption = 'Scheduling';

                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field("Requested Completion Date"; Rec."Requested Completion Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the requested completion date.';
                }
                field("Estimated Completion Date"; Rec."Estimated Completion Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated completion date.';
                }
                field("Actual Completion Date"; Rec."Actual Completion Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual completion date.';
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Rush Processing"; Rec."Rush Processing")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether rush processing is applied.';
                }
                field("Standard Price"; Rec."Standard Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard price.';
                }
                field("Rush Premium Amount"; Rec."Rush Premium Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rush premium amount.';
                }
                field("Total Price"; Rec."Total Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total price.';
                    Style = Strong;
                }
            }
        }
        area(FactBoxes)
        {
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
            action(AdvanceStep)
            {
                ApplicationArea = All;
                Caption = 'Advance to Next Step';
                Image = NextRecord;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Advances the refresh order to the next process step.';

                trigger OnAction()
                var
                    Engine: Codeunit "Refresh Process Engine";
                begin
                    Engine.AdvanceToNextStep(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CalculatePrice)
            {
                ApplicationArea = All;
                Caption = 'Calculate Price';
                Image = CalculateCost;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Calculates the total price including any rush premium.';

                trigger OnAction()
                var
                    Engine: Codeunit "Refresh Process Engine";
                begin
                    Engine.CalculatePrice(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(InitializeTemplate)
            {
                ApplicationArea = All;
                Caption = 'Initialize from Template';
                Image = Template;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Initializes the order from the selected process template.';

                trigger OnAction()
                var
                    Engine: Codeunit "Refresh Process Engine";
                begin
                    Rec.TestField("Template Code");
                    Engine.InitializeFromTemplate(Rec, Rec."Template Code");
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
