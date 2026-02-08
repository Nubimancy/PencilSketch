namespace Nubimancy.AleQuality.Quality;

page 62048 "Quality Incident List"
{
    ApplicationArea = All;
    Caption = 'Quality Incident List';
    PageType = List;
    AboutTitle = 'About Quality Incidents';
    AboutText = 'View quality incidents detected during ale quality checks. Monitor incident status, affected batches, quality grades at detection, and assigned investigators for resolution.';
    SourceTable = "Quality Incident";
    UsageCategory = Lists;
    Editable = false;
    CardPageId = "Quality Incident Management";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident description.';
                }
                field("Incident Date"; Rec."Incident Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the incident status.';
                    StyleExpr = StatusStyleExpr;
                }
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the batch.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
                field("Quality Grade at Detection"; Rec."Quality Grade at Detection")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality grade at detection.';
                }
                field("Assigned To"; Rec."Assigned To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who is assigned.';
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
            Rec.Status::Open:
                StatusStyleExpr := 'Attention';
            Rec.Status::Investigating:
                StatusStyleExpr := 'Ambiguous';
            Rec.Status::"Root Cause Identified":
                StatusStyleExpr := 'Standard';
            Rec.Status::Resolved:
                StatusStyleExpr := 'Favorable';
            Rec.Status::Closed:
                StatusStyleExpr := 'Subordinate';
            else
                StatusStyleExpr := 'Standard';
        end;
    end;

    var
        StatusStyleExpr: Text;
}
