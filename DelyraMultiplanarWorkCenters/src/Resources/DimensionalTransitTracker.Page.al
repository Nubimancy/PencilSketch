namespace Nubimancy.MultiPlanar.Resources;

page 59004 "Dimensional Transit Tracker"
{
    Caption = 'Dimensional Transit Tracker';
    PageType = List;
    SourceTable = "Dimensional Transit Log";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;
    AboutTitle = 'Track dimensional material transit';
    AboutText = 'Monitor material and resource movement between dimensional work centers and the real world. Track transit direction, stability ratings at transfer, and dimensional crossing logs for production materials.';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = All;
                }
                field("Dimensional Work Center"; Rec."Dimensional Work Center")
                {
                    Caption = 'Dimensional Work Center';
                    ToolTip = 'Specifies the work center.';
                    ApplicationArea = All;
                }
                field("Transit Direction"; Rec."Transit Direction")
                {
                    Caption = 'Transit Direction';
                    ToolTip = 'Specifies the transit direction.';
                    ApplicationArea = All;
                }
                field("Transit Type"; Rec."Transit Type")
                {
                    Caption = 'Transit Type';
                    ToolTip = 'Specifies the transit type.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ToolTip = 'Specifies the item number.';
                    ApplicationArea = All;
                }
                field("Resource No."; Rec."Resource No.")
                {
                    Caption = 'Resource No.';
                    ToolTip = 'Specifies the resource number.';
                    ApplicationArea = All;
                }
                field("Quantity"; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the quantity.';
                    ApplicationArea = All;
                }
                field("Real World Transit DateTime"; Rec."Real World Transit DateTime")
                {
                    Caption = 'Real World Transit DateTime';
                    ToolTip = 'Specifies the real-world transit time.';
                    ApplicationArea = All;
                }
                field("Production Order No."; Rec."Production Order No.")
                {
                    Caption = 'Production Order No.';
                    ToolTip = 'Specifies the production order.';
                    ApplicationArea = All;
                }
                field("Stability Rating at Transit"; Rec."Stability Rating at Transit")
                {
                    Caption = 'Stability Rating at Transit';
                    ToolTip = 'Specifies the stability rating at transit time.';
                    ApplicationArea = All;
                }
                field("Notes"; Rec.Notes)
                {
                    Caption = 'Notes';
                    ToolTip = 'Specifies transit notes.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
