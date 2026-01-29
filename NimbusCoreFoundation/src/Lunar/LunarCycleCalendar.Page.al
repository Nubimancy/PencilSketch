namespace Nubimancy.CoreFoundation.Lunar;

page 80041 "Lunar Cycle Calendar"
{
    ApplicationArea = All;
    Caption = 'Lunar Cycle Calendar';
    Editable = false;
    PageType = List;
    SourceTable = "Moon Phase";
    SourceTableView = sorting("Date", "Moon Type");
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Date"; Rec."Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date.';
                }
                field("Moon Type"; Rec."Moon Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the moon.';
                }
                field("Cycle Phase"; Rec."Cycle Phase")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phase.';
                }
                field("Illumination Pct"; Rec."Illumination Pct")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies illumination percentage.';
                }
                field("Days Into Cycle"; Rec."Days Into Cycle")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies days into cycle.';
                }
            }
        }
    }
}
