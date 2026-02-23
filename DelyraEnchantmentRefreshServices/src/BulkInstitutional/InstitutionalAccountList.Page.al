namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60058 InstitutionalAccountList
{
    ApplicationArea = All;
    Caption = 'Institutional Accounts';
    CardPageId = InstitutionalAccountCard;
    PageType = List;
    AboutTitle = 'Browse institutional accounts';
    AboutText = 'View all institutional accounts set up for bulk enchantment service orders. Filter by account type and status to find specific government bodies, guilds, or academies.';
    SourceTable = InstitutionalAccount;
    SourceTableView = sorting(AccountType, Status);
    UsageCategory = Lists;

    var
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Account No."; Rec.AccountNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the account number.';
                }
                field("Account Name"; Rec.AccountName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution name.';
                }
                field("Account Type"; Rec.AccountType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of institution.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the account status.';
                }
                field("Assigned Pricing Tier"; Rec.AssignedPricingTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the assigned volume pricing tier.';
                }
                field("Credit Limit"; Rec.CreditLimit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the credit limit.';
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked customer for billing.';
                }
                field("Last Order Date"; Rec.LastOrderDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the most recent bulk order.';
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

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Active:
                StatusStyleExpr := 'Favorable';
            Rec.Status::OnHold:
                StatusStyleExpr := 'Attention';
            Rec.Status::Closed:
                StatusStyleExpr := 'Unfavorable';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
