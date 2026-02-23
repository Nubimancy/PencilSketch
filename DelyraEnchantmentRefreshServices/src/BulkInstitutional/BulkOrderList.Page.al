namespace Nubimancy.EnchantRefresh.BulkInstitutional;

page 60061 BulkOrderList
{
    ApplicationArea = All;
    Caption = 'Bulk Orders';
    CardPageId = BulkOrderCard;
    PageType = List;
    AboutTitle = 'Browse bulk institutional orders';
    AboutText = 'View all bulk enchantment orders from institutional clients. Filter by status or account to manage draft, confirmed, and in-progress contracts.';
    SourceTable = BulkOrderHeader;
    SourceTableView = sorting(Status, InstitutionalAccountNo);
    UsageCategory = Lists;

    var
        StatusStyleExpr: Text;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Order No."; Rec.OrderNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bulk order number.';
                }
                field("Institutional Account No."; Rec.InstitutionalAccountNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institutional account.';
                }
                field("Account Name"; Rec.AccountName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institution name.';
                }
                field("Contract Start"; Rec.ContractStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract start date.';
                }
                field("Contract End"; Rec.ContractEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the contract end date.';
                }
                field("Total Order Value"; Rec.TotalOrderValue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total committed order value.';
                }
                field("Assigned Pricing Tier"; Rec.AssignedPricingTier)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the volume pricing tier applied.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleExpr;
                    ToolTip = 'Specifies the order status.';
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
            action(NewBulkOrder)
            {
                ApplicationArea = All;
                Caption = 'New Bulk Order';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                RunObject = page BulkOrderCard;
                RunPageMode = Create;
                ToolTip = 'Creates a new bulk institutional order.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Confirmed,
            Rec.Status::InProgress,
            Rec.Status::Fulfilled:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyleExpr := 'Unfavorable';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;
}
