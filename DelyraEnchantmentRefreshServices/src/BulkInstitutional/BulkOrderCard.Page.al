namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60060 BulkOrderCard
{
    ApplicationArea = All;
    Caption = 'Bulk Order';
    PageType = Card;
    AboutTitle = 'Manage bulk institutional orders';
    AboutText = 'Create and manage bulk enchantment orders from governments, guilds, and academies. Define the contract period, enchantment types, quantities, and volume pricing. Confirm the order to lock it for fulfilment.';
    SourceTable = BulkOrderHeader;
    UsageCategory = None;

    var
        CanConfirmExpr: Boolean;
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Order No."; Rec.OrderNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bulk order number.';
                }
                field("Institutional Account No."; Rec.InstitutionalAccountNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institutional account that placed this order.';
                }
                field("Account Name"; Rec.AccountName)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the name of the institutional account.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the current status of this bulk order.';
                }
            }
            group(ContractTerms)
            {
                Caption = 'Contract Terms';

                field("Contract Start"; Rec.ContractStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract period start date.';
                }
                field("Contract End"; Rec.ContractEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract period end date.';
                }
                field("Assigned Pricing Tier"; Rec.AssignedPricingTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the volume pricing tier applied to all lines.';
                }
                field("Total Order Value"; Rec.TotalOrderValue)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the total committed value across all order lines.';
                }
                field("Account Manager No."; Rec.AccountManagerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account manager resource responsible for this order.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies any additional notes or contract terms.';
                }
            }
            part(Lines; BulkOrderLines)
            {
                ApplicationArea = All;
                Caption = 'Order Lines';
                SubPageLink = OrderNo = field(OrderNo);
                UpdatePropagation = Both;
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmOrder)
            {
                ApplicationArea = All;
                Caption = 'Confirm Order';
                Enabled = CanConfirmExpr;
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Confirms the bulk order, locking the contract terms and lines. After confirmation the order moves to In Progress as lines are fulfilled.';

                trigger OnAction()
                begin
                    Rec.Confirm();
                    CurrPage.Update(false);
                end;
            }
            action(ApplyTierDiscounts)
            {
                ApplicationArea = All;
                Caption = 'Apply Tier Discounts';
                Enabled = Rec.Status = Rec.Status::Draft;
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Applies the pricing tier discount percentage to all order lines based on their quantities.';

                trigger OnAction()
                begin
                    ApplyDiscountsFromTier();
                    CurrPage.Update(true);
                end;
            }
        }
        area(Navigation)
        {
            action(InstitutionalAccount)
            {
                ApplicationArea = All;
                Caption = 'Institutional Account';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Opens the institutional account linked to this order.';

                trigger OnAction()
                var
                    Account: Record InstitutionalAccount;
                begin
                    if Account.Get(Rec.InstitutionalAccountNo) then
                        Page.Run(Page::InstitutionalAccountCard, Account);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdatePageState();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdatePageState();
    end;

    local procedure UpdatePageState()
    begin
        CanConfirmExpr := Rec.Status = Rec.Status::Draft;

        case Rec.Status of
            Rec.Status::Confirmed,
            Rec.Status::InProgress:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Fulfilled:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyleExpr := 'Unfavorable';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;

    local procedure ApplyDiscountsFromTier()
    var
        Line: Record BulkOrderLine;
        Tier: Record VolumePricingTier;
    begin
        if Rec.AssignedPricingTier = '' then
            exit;
        if not Tier.Get(Rec.AssignedPricingTier) then
            exit;

        Line.SetRange(OrderNo, Rec.OrderNo);
        if Line.FindSet(true) then
            repeat
                Line.LineDiscountPercent := Tier.DiscountPercent;
                Line.Modify(true);
            until Line.Next() = 0;

        Rec.RecalculateTotalValue();
    end;
}
