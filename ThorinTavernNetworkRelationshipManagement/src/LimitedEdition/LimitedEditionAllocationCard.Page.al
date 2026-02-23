namespace Nubimancy.TavernNetwork.LimitedEdition;

page 63051 LimitedEditionAllocationCard
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Limited Edition Allocation';
    PageType = Card;
    SourceTable = LimitedEditionAllocation;
    AboutTitle = 'About Limited Edition Allocation';
    AboutText = 'Track the total supply and allocation of limited edition or seasonal ales. Manage the waitlist queue — customers request units, the Allocation Manager assigns positions, and fulfilment is tracked here.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(AllocationNo.; Rec.AllocationNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the unique identifier for this allocation.';
                }
                field(AleTypeCode; Rec.AleTypeCode)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the limited edition ale item.';
                }
                field(AleDescription; Rec.AleDescription)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the ale description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the current allocation status.';
                    StyleExpr = StatusStyle;
                }
                field(BreweryVendorNo.; Rec.BreweryVendorNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the producing brewery vendor.';
                }
            }
            group(AllocationUnits)
            {
                Caption = 'Allocation Units';

                field(TotalUnits; Rec.TotalUnits)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the total units available in this limited edition run.';
                }
                field(AllocatedUnits; Rec.AllocatedUnits)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the number of units already allocated.';
                }
                field(RemainingUnits; Rec.RemainingUnits)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the remaining unallocated units.';
                    StyleExpr = RemainingStyle;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';

                field(ReleaseDate; Rec.ReleaseDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this ale is available for distribution.';
                }
                field(AllocationDeadline; Rec.AllocationDeadline)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the deadline for allocation requests.';
                }
            }
            group(Notes)
            {
                Caption = 'Notes';

                field(Description; Rec.Description)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies additional information about this limited edition release.';
                }
            }
            part(Waitlist; AllocationWaitlistSubpage)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Waitlist';
                SubPageLink = AllocationNo. = field(AllocationNo.);
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = 'Nubimancy-Distribution';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenAllocation)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Open for Requests';
                Image = ReOpen;
                ToolTip = 'Open this allocation so customers can request waitlist positions.';
                Enabled = CanOpen;

                trigger OnAction()
                var
                    AllocMgr: Codeunit AllocationManager;
                begin
                    AllocMgr.OpenAllocation(Rec.AllocationNo.);
                    CurrPage.Update(false);
                end;
            }
            action(CloseAllocation)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Close Allocation';
                Image = Close;
                ToolTip = 'Close this allocation, preventing further waitlist registrations.';
                Enabled = CanClose;

                trigger OnAction()
                var
                    AllocMgr: Codeunit AllocationManager;
                begin
                    AllocMgr.CloseAllocation(Rec.AllocationNo.);
                    CurrPage.Update(false);
                end;
            }
            action(ProcessNextInQueue)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Fulfil Next in Queue';
                Image = NextSet;
                ToolTip = 'Fulfil the next unfulfilled waitlist entry in position order.';

                trigger OnAction()
                var
                    AllocMgr: Codeunit AllocationManager;
                begin
                    AllocMgr.ProcessNextInQueue(Rec.AllocationNo.);
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyles();
        CanOpen := Rec.Status = Rec.Status::Planned;
        CanClose := Rec.Status <> Rec.Status::Closed;
    end;

    local procedure SetStyles()
    begin
        if Rec.Status = Rec.Status::FullyAllocated then
            StatusStyle := 'Attention'
        else if Rec.Status = Rec.Status::Open then
            StatusStyle := 'Favorable'
        else if Rec.Status = Rec.Status::Closed then
            StatusStyle := 'Subordinate'
        else
            StatusStyle := 'Standard';

        if Rec.RemainingUnits <= 0 then
            RemainingStyle := 'Attention'
        else if Rec.RemainingUnits <= 5 then
            RemainingStyle := 'Ambiguous'
        else
            RemainingStyle := 'Favorable';
    end;

    var
        StatusStyle: Text;
        RemainingStyle: Text;
        CanOpen: Boolean;
        CanClose: Boolean;
}
