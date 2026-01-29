namespace Nubimancy.Manufacturing.Production;

pageextension 83011 "Production BOM Card" extends "Production BOM"
{
    layout
    {
        addafter(General)
        {
            group("Magical Components")
            {
                Caption = 'Magical Components';

                field("BOM Version Notes"; Rec."BOM Version Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies version notes and change history for this bill of materials.';
                    MultiLine = true;
                }
                field("Magical Component Classification"; Rec."Magical Component Classification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the magical component classification for components in this BOM.';
                }
                field("Contains Rare Materials"; Rec."Contains Rare Materials")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this BOM contains rare or precious materials requiring special handling.';
                }
            }
        }
    }
}
