namespace Nubimancy.CreatureCare.Feeding;

using Microsoft.Inventory.Item;
using Nubimancy.CreatureCare.Species;

tableextension 56001 "Item Dietary Ext." extends Item
{
    fields
    {
        field(56000; "Is Creature Food"; Boolean)
        {
            Caption = 'Is Creature Food';
            ToolTip = 'Specifies whether this item is used as creature food.';
            DataClassification = CustomerContent;
        }
        field(56001; "Diet Category"; Text[100])
        {
            Caption = 'Diet Category';
            ToolTip = 'Specifies the dietary category for this food item.';
            DataClassification = CustomerContent;
        }
        field(56002; "Suitable Species"; Text[250])
        {
            Caption = 'Suitable Species';
            ToolTip = 'Specifies the species codes this food item is suitable for.';
            DataClassification = CustomerContent;
        }
        field(56003; "Suitable Lifecycle Stages"; Text[100])
        {
            Caption = 'Suitable Lifecycle Stages';
            ToolTip = 'Specifies which lifecycle stages this food is suitable for.';
            DataClassification = CustomerContent;
        }
        field(56004; "Nutritional Notes"; Text[250])
        {
            Caption = 'Nutritional Notes';
            ToolTip = 'Specifies nutritional information relevant to creature care.';
            DataClassification = CustomerContent;
        }
        field(56005; "Is Supplement"; Boolean)
        {
            Caption = 'Is Supplement';
            ToolTip = 'Specifies whether this item is a dietary supplement.';
            DataClassification = CustomerContent;
        }
        field(56006; "Supplement Type"; Text[100])
        {
            Caption = 'Supplement Type';
            ToolTip = 'Specifies the type of supplement (calcium, vitamin, mineral, etc.).';
            DataClassification = CustomerContent;
        }
        field(56007; "Storage Requirements"; Text[250])
        {
            Caption = 'Storage Requirements';
            ToolTip = 'Specifies special storage requirements for this creature food item.';
            DataClassification = CustomerContent;
        }
    }
}
