namespace Nubimancy.AleQuality.Quality;

page 62049 "Quality Incident Management"
{
    ApplicationArea = All;
    Caption = 'Quality Incident Management';
    PageType = Card;
    AboutTitle = 'About Quality Incident Management';
    AboutText = 'Investigate and resolve ale quality incidents. Document root cause, resolution details, affected batches, detection checkpoints, and assign investigators for quality assurance.';
    SourceTable = "Quality Incident";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
                    ToolTip = 'Specifies the investigation status.';
                }
                field("Assigned To"; Rec."Assigned To")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who is investigating.';
                }
                field("Reported By"; Rec."Reported By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who reported the incident.';
                }
            }
            group("Batch & Product")
            {
                Caption = 'Batch & Product';

                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the affected batch.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the affected item.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the brewery vendor.';
                }
            }
            group(Detection)
            {
                Caption = 'Detection';

                field("Detected At Checkpoint"; Rec."Detected At Checkpoint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies where detected.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the detection location.';
                }
                field("Quality Grade at Detection"; Rec."Quality Grade at Detection")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality grade at detection.';
                }
            }
            group(Investigation)
            {
                Caption = 'Investigation';

                field("Root Cause"; Rec."Root Cause")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the root cause.';
                    MultiLine = true;
                }
                field(Resolution; Rec.Resolution)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resolution.';
                    MultiLine = true;
                }
                field("Resolution Date"; Rec."Resolution Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resolution date.';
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
}
