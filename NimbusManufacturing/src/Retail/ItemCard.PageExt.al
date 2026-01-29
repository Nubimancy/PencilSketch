namespace Nubimancy.Manufacturing.Retail;

using Nubimancy.Manufacturing.Production;

pageextension 83060 "Item Card Mfg Ext" extends "Item Card"
{
    layout
    {
        addafter(General)
        {
            group("Production & Enchantment")
            {
                Caption = 'Production & Enchantment';

                field("Production Category"; Rec."Production Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the production category for this item, used to classify manufacturing requirements.';
                }
                field("Quality Requirements"; Rec."Quality Requirements")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quality control requirements that must be met during production of this item.';
                }
                field("Retail Display Data"; Rec."Retail Display Data")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies retail display information for this item, used in retail integration scenarios.';
                }
                field("Enchantment Classification"; Rec."Enchantment Classification")
                {
                    ApplicationArea = 'Nubimancy-Workshop';
                    ToolTip = 'Specifies the enchantment classification for this item, used for magical properties and special handling.';
                }
            }
        }
    }
}
