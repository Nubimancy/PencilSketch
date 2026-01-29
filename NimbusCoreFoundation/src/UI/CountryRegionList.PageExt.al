namespace Nubimancy.CoreFoundation.UI;

pageextension 80003 "Countries/Regions Ext" extends "Countries/Regions"
{
    layout
    {
        addafter(Name)
        {
            field("Realm Type"; Rec."Realm Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the political structure of this realm.';
            }
            field("Climate Zone"; Rec."Climate Zone")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the base climate zone for this realm.';
            }
        }
    }
}
