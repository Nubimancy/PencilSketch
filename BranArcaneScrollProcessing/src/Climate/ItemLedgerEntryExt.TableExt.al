namespace Nubimancy.ArcaneScroll.Climate;

using Microsoft.Inventory.Ledger;

tableextension 51002 "ILE Ext. - Arcane Scroll" extends "Item Ledger Entry"
{
    fields
    {
        field(51000; "Scrying Update Entry No."; Integer)
        {
            Caption = 'Scrying Update Entry No.';
            ToolTip = 'Specifies the scrying update log entry that created this ledger entry.';
            DataClassification = CustomerContent;
        }
        field(51001; "Scrying Service Provider"; Code[20])
        {
            Caption = 'Scrying Service Provider';
            ToolTip = 'Specifies the scrying service provider that detected this inventory change.';
            DataClassification = CustomerContent;
        }
        field(51002; "Preservation Status"; Enum "Preservation Status")
        {
            Caption = 'Preservation Status';
            ToolTip = 'Specifies the preservation status of the item at the time of this ledger entry.';
            DataClassification = CustomerContent;
        }
        field(51003; "Preservation Effectiveness Pct"; Decimal)
        {
            Caption = 'Preservation Effectiveness %';
            ToolTip = 'Specifies the preservation effectiveness percentage at the time of this entry.';
            DataClassification = CustomerContent;
        }
        field(51004; "Is Scrying Adjustment"; Boolean)
        {
            Caption = 'Is Scrying Adjustment';
            ToolTip = 'Specifies whether this entry was created from a scrying-based inventory adjustment.';
            DataClassification = CustomerContent;
        }
    }
}
