namespace Nubimancy.ArcaneScroll.Scrying;

page 51003 "Scrying Update Card"
{
    Caption = 'Scrying Update Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "Scrying Update Log";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number for this scrying update.';
                    Editable = false;
                }
                field("Scrying Date"; Rec."Scrying Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date the scrying was performed.';
                }
                field("Scrying Time"; Rec."Scrying Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time the scrying was performed.';
                }
                field("Service Provider Code"; Rec."Service Provider Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scrying service provider.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location that was scried.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item that was scried.';
                }
            }
            group(Quantities)
            {
                Caption = 'Quantities';

                field("System Quantity"; Rec."System Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the system quantity before scrying.';
                }
                field("Scried Quantity"; Rec."Scried Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity detected by scrying.';
                }
                field(Discrepancy; Rec.Discrepancy)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the discrepancy.';
                }
            }
            group(Review)
            {
                Caption = 'Review';

                field("Accuracy Rating"; Rec."Accuracy Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the accuracy rating.';
                }
                field("Update Status"; Rec."Update Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the processing status.';
                }
                field("Reviewed By"; Rec."Reviewed By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who reviewed this update.';
                }
                field("Review Date"; Rec."Review Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the review was completed.';
                }
                field("Adjustment Posted"; Rec."Adjustment Posted")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the adjustment was posted.';
                }
            }
        }
    }
}
