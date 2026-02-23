namespace Nubimancy.TavernNetwork.LimitedEdition;

page 63053 AllocationWaitlistSubpage
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Waitlist';
    PageType = ListPart;
    SourceTable = AllocationWaitlist;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(Position; Rec.Position)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the position in the allocation queue.';
                }
                field(WaitlistNo.; Rec.WaitlistNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the waitlist entry number.';
                }
                field(CustomerNo.; Rec.CustomerNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the customer requesting allocation.';
                }
                field(RequestedQuantity; Rec.RequestedQuantity)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the number of units requested.';
                }
                field(RequestDate; Rec.RequestDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date the request was submitted.';
                }
                field(Fulfilled; Rec.Fulfilled)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether this waitlist entry has been fulfilled.';
                }
                field(FulfilledQuantity; Rec.FulfilledQuantity)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the actual units fulfilled.';
                }
                field(FulfilledDate; Rec.FulfilledDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the fulfilment date.';
                }
                field(NotificationSent; Rec.NotificationSent)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies whether the customer was notified.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FulfilEntry)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Fulfil Entry';
                Image = Approve;
                ToolTip = 'Fulfil the selected waitlist entry, reducing the remaining allocation units.';

                trigger OnAction()
                var
                    AllocMgr: Codeunit AllocationManager;
                begin
                    AllocMgr.FulfilWaitlistEntry(Rec.WaitlistNo.);
                    CurrPage.Update(false);
                end;
            }
            action(RemoveEntry)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Remove from Waitlist';
                Image = Delete;
                ToolTip = 'Remove the selected entry from the waitlist and resequence remaining positions.';

                trigger OnAction()
                var
                    AllocMgr: Codeunit AllocationManager;
                begin
                    AllocMgr.RemoveFromWaitlist(Rec.WaitlistNo.);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
