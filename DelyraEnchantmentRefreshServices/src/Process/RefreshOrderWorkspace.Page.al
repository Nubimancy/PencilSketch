namespace Nubimancy.EnchantRefresh.Process;

using Nubimancy.EnchantRefresh.CoreModel;
using Nubimancy.EnchantRefresh.HazardousMaterials;

page 60010 RefreshOrderWorkspace
{
    ApplicationArea = All;
    Caption = 'Refresh Order Workspace';
    PageType = Card;
    AboutTitle = 'Execute enchantment refresh processes';
    AboutText = 'Workspace for executing enchantment refresh orders. Manage process steps, track degradation levels, calculate pricing, and monitor effectiveness restoration from initial assessment through completion.';
    SourceTable = RefreshOrder;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec.CustomerName)
                {
                    ApplicationArea = All;
                }
                field("Service Item No."; Rec.ServiceItemNo)
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec.ItemNo)
                {
                    ApplicationArea = All;
                }
                field("Service Contract No."; Rec.ServiceContractNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked service contract.';
                }
            }
            group(Enchantment)
            {
                Caption = 'Enchantment Details';

                field("Enchantment Type Code"; Rec.EnchantmentTypeCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the enchantment type on the item.';
                }
                field("Refresh Method"; Rec.RefreshMethod)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the refresh method selected.';
                }
                field("Template Code"; Rec.TemplateCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the process template being followed.';
                }
                field("Degradation Level"; Rec.DegradationLevel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation level at intake.';
                }
                field("Initial Effectiveness Pct"; Rec.InitialEffectivenessPct)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the effectiveness at intake.';
                }
                field("Final Effectiveness Pct"; Rec.FinalEffectivenessPct)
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
                field("Current Step No."; Rec.CurrentStepNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step number.';
                }
                field("Current Step Name"; Rec.CurrentStepName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current step name.';
                    Style = Strong;
                }
                field("Step Started DateTime"; Rec.StepStartedDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the current step started.';
                }
                field("Step Due DateTime"; Rec.StepDueDateTime)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the current step is due.';
                }
                field("Assigned Resource"; Rec.AssignedResource)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned resource.';
                }
            }
            group(Scheduling)
            {
                Caption = 'Scheduling';

                field("Order Date"; Rec.OrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the order date.';
                }
                field("Requested Completion Date"; Rec.RequestedCompletionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the requested completion date.';
                }
                field("Estimated Completion Date"; Rec.EstimatedCompletionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated completion date.';
                }
                field("Actual Completion Date"; Rec.ActualCompletionDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual completion date.';
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Rush Processing"; Rec.RushProcessing)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether rush processing is applied.';
                }
                field("Standard Price"; Rec.StandardPrice)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the standard price.';
                }
                field("Rush Premium Amount"; Rec.RushPremiumAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the rush premium amount.';
                }
                field("Total Price"; Rec.TotalPrice)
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
                    Engine: Codeunit "RefreshProcessEngine";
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
                    Engine: Codeunit "RefreshProcessEngine";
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
                    Engine: Codeunit "RefreshProcessEngine";
                begin
                    Rec.TestField("Template Code");
                    Engine.InitializeFromTemplate(Rec, Rec.TemplateCode);
                    CurrPage.Update(false);
                end;
            }
            action(ConfirmOrder)
            {
                ApplicationArea = All;
                Caption = 'Confirm Order';
                Image = Confirm;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Verifies that the assigned enchanter holds all required certifications for any hazardous materials on this order. Blocks confirmation if a required certification is missing.';

                trigger OnAction()
                var
                    CertChecker: Codeunit MaterialCertificationChecker;
                begin
                    CertChecker.CheckOrderCertifications(Rec);
                    Message('Order %1 has passed certification checks and is confirmed for processing.', Rec.No);
                end;
            }
        }
    }
}
