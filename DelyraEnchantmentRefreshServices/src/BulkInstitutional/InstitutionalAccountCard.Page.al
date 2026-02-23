namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60057 InstitutionalAccountCard
{
    ApplicationArea = All;
    Caption = 'Institutional Account';
    PageType = Card;
    AboutTitle = 'Manage bulk institutional clients';
    AboutText = 'Configure institutional accounts for governments, guilds, academies, and other large-scale enchantment service clients. Assign pricing tiers and credit limits to control bulk order terms.';
    SourceTable = InstitutionalAccount;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Account No."; Rec.AccountNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique account number.';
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
                field("Account Opened Date"; Rec.AccountOpenedDate)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date this account was opened.';
                }
                field("Last Order Date"; Rec.LastOrderDate)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the date of the most recent bulk order.';
                }
            }
            group(ContactBilling)
            {
                Caption = 'Contact and Billing';

                field("Contact No."; Rec.ContactNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the primary contact for this account.';
                }
                field("Customer No."; Rec.CustomerNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked BC customer record for billing.';
                }
            }
            group(PricingCredit)
            {
                Caption = 'Pricing and Credit';

                field("Assigned Pricing Tier"; Rec.AssignedPricingTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the volume pricing tier applied to bulk orders from this account.';
                }
                field("Credit Limit"; Rec.CreditLimit)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum outstanding order value for this account.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ToolTip = 'Specifies additional notes about this institutional account.';
                }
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
        area(Navigation)
        {
            action(BulkOrders)
            {
                ApplicationArea = All;
                Caption = 'Bulk Orders';
                Image = Order;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = page BulkOrderList;
                RunPageLink = InstitutionalAccountNo = field(AccountNo);
                ToolTip = 'View all bulk orders placed by this institutional account.';
            }
        }
    }

    var
        StatusStyleExpr: Text;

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
