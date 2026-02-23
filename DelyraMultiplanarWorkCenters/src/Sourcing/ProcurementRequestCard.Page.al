namespace Nubimancy.MultiPlanar.Sourcing;

page 59013 ProcurementRequestCard
{
    Caption = 'Procurement Request Card';
    PageType = Card;
    SourceTable = ProcurementRequest;
    ApplicationArea = 'Nubimancy-Workshop';
    AboutTitle = 'Exotic material procurement request';
    AboutText = 'Manage a formal request to source a new exotic material from the realms. Link a candidate vendor once identified, then fulfil or cancel the request as the sourcing process concludes.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(RequestNo; Rec.RequestNo)
                {
                    Caption = 'Request No.';
                    ToolTip = 'Specifies the unique request number.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                    ToolTip = 'Specifies the current status of this request.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    StyleExpr = StatusStyle;
                }
                field(RequesterUserID; Rec.RequesterUserID)
                {
                    Caption = 'Requester';
                    ToolTip = 'Specifies who raised this request.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    Editable = false;
                }
                field(RequestDate; Rec.RequestDate)
                {
                    Caption = 'Request Date';
                    ToolTip = 'Specifies when the request was raised.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(RequiredByDate; Rec.RequiredByDate)
                {
                    Caption = 'Required By Date';
                    ToolTip = 'Specifies when the material is needed for production.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Material)
            {
                Caption = 'Material';

                field(MaterialType; Rec.MaterialType)
                {
                    Caption = 'Material Type';
                    ToolTip = 'Specifies the type of exotic material being sourced.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(MaterialItemNo; Rec.MaterialItemNo)
                {
                    Caption = 'Material Item No.';
                    ToolTip = 'Specifies the BC Item linked to this material type.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(QuantityRequired; Rec.QuantityRequired)
                {
                    Caption = 'Quantity Required';
                    ToolTip = 'Specifies the quantity needed.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(UnitOfMeasure; Rec.UnitOfMeasure)
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(Sourcing)
            {
                Caption = 'Sourcing';

                field(TargetRealm; Rec.TargetRealm)
                {
                    Caption = 'Target Realm';
                    ToolTip = 'Specifies the preferred realm or region to source from.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(TargetRealmCode; Rec.TargetRealmCode)
                {
                    Caption = 'Target Realm Code';
                    ToolTip = 'Specifies the BC Country/Region code for the target realm.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
                field(CandidateVendorNo; Rec.CandidateVendorNo)
                {
                    Caption = 'Candidate Vendor No.';
                    ToolTip = 'Specifies the rare material vendor identified as a candidate.';
                    ApplicationArea = 'Nubimancy-Workshop';
                }
            }
            group(AdditionalInfo)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies additional notes about this procurement request.';
                    ApplicationArea = 'Nubimancy-Workshop';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Submit)
            {
                Caption = 'Submit';
                ToolTip = 'Submit this draft request to begin the sourcing process.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status = Rec.Status::Draft;

                trigger OnAction()
                begin
                    Rec.Status := ProcurementRequestStatus::Submitted;
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
            action(FulfilRequest)
            {
                Caption = 'Fulfil Request';
                ToolTip = 'Mark this request as fulfilled once the vendor has supplied the material.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = Rec.Status in [Rec.Status::VendorIdentified, Rec.Status::UnderNegotiation];

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.FulfilRequest(Rec.RequestNo);
                    CurrPage.Update(false);
                end;
            }
            action(CancelRequest)
            {
                Caption = 'Cancel Request';
                ToolTip = 'Cancel this procurement request.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                Enabled = not (Rec.Status in [Rec.Status::Fulfilled, Rec.Status::Cancelled]);

                trigger OnAction()
                var
                    Workflow: Codeunit VendorOnboardingWorkflow;
                begin
                    Workflow.CancelRequest(Rec.RequestNo);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(ViewVendor)
            {
                Caption = 'View Vendor';
                ToolTip = 'Open the rare material vendor card for the candidate vendor.';
                ApplicationArea = 'Nubimancy-Workshop';
                Image = Navigate;
                Enabled = Rec.CandidateVendorNo <> '';

                trigger OnAction()
                var
                    Vendor: Record RareMaterialVendor;
                begin
                    if Vendor.Get(Rec.CandidateVendorNo) then
                        Page.Run(Page::RareMaterialVendorCard, Vendor);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStatusStyle();
    end;

    local procedure SetStatusStyle()
    begin
        case Rec.Status of
            Rec.Status::Fulfilled:
                StatusStyle := 'Favorable';
            Rec.Status::VendorIdentified, Rec.Status::UnderNegotiation:
                StatusStyle := 'Attention';
            Rec.Status::Draft, Rec.Status::Submitted:
                StatusStyle := 'Standard';
            Rec.Status::Cancelled:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}
