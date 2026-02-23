namespace Nubimancy.EnchantRefresh.Authentication;

page 60065 ExpertWitnessCaseItems
{
    ApplicationArea = All;
    Caption = 'Items Under Dispute';
    PageType = ListPart;
    AboutTitle = 'Items under dispute';
    AboutText = 'List the specific items whose enchantment authenticity or quality is under dispute in this case. Link each item to an authentication request as evidence and record Delyra''s expert assessment conclusion for each.';
    SourceTable = ExpertWitnessCaseItem;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Line No."; Rec.LineNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the line number.';
                }
                field("Auth Request No."; Rec.AuthRequestNo)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication request that serves as evidence for this disputed item.';

                    trigger OnValidate()
                    begin
                        Rec.RefreshFromAuthRequest();
                    end;
                }
                field("Auth Request Status"; Rec.AuthRequestStatus)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the current status of the linked authentication request.';
                }
                field("Item Description"; Rec.ItemDescription)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the item under dispute.';
                }
                field("Assessment Conclusion"; Rec.AssessmentConclusion)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Delyra''s expert conclusion for this item, as it will appear in the testimony.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(RefreshStatuses)
            {
                ApplicationArea = All;
                Caption = 'Refresh Auth Statuses';
                Image = Refresh;
                ToolTip = 'Refreshes the authentication request status for all items on this case from the current record data.';

                trigger OnAction()
                var
                    CaseItem: Record ExpertWitnessCaseItem;
                begin
                    CaseItem.SetRange(CaseNo, Rec.CaseNo);
                    if CaseItem.FindSet(true) then
                        repeat
                            CaseItem.RefreshFromAuthRequest();
                            CaseItem.Modify(true);
                        until CaseItem.Next() = 0;
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
