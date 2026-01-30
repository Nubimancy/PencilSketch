namespace Nubimancy.AleQuality.Quality;

using Nubimancy.AleQuality.Preservation;

tableextension 62032 "Item Ledger Entry Ale Ext" extends "Item Ledger Entry"
{
    fields
    {
        field(62000; "Batch Quality Record No."; Integer)
        {
            Caption = 'Batch Quality Record No.';
            DataClassification = CustomerContent;
            TableRelation = "Batch Quality Record"."Entry No.";
            ToolTip = 'Specifies the linked batch quality record for full traceability.';
        }
        field(62001; "Preservation Status %"; Decimal)
        {
            Caption = 'Preservation Status %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the preservation effectiveness percentage at the time of this transaction.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(62002; "Preservation Level"; Enum "Preservation Level")
        {
            Caption = 'Preservation Level';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the preservation level at the time of this transaction.';
        }
        field(62003; "Quality Grade"; Enum "Quality Grade")
        {
            Caption = 'Quality Grade';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the quality grade at the time of this transaction.';
        }
    }
}
