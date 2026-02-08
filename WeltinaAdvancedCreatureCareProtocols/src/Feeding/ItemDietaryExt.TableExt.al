namespace Nubimancy.CreatureCare.Feeding;

using Microsoft.Inventory.Item;
using Nubimancy.CreatureCare.Species;

tableextension 56001 ItemDietaryExt. extends Item
{
    fields
    {
        field(56000; PTEIsCreatureFood; Boolean)
        {
            Caption = 'Is Creature Food';
            ToolTip = 'Specifies whether this item is used as creature food.';
            DataClassification = CustomerContent;
        }
        field(56001; PTEDietCategory; Text[100])
        {
            Caption = 'Diet Category';
            ToolTip = 'Specifies the dietary category for this food item.';
            DataClassification = CustomerContent;
        }
        field(56002; PTESuitableSpecies; Text[250])
        {
            Caption = 'Suitable Species';
            ToolTip = 'Specifies the species codes this food item is suitable for.';
            DataClassification = CustomerContent;
        }
        field(56003; PTESuitableLifecycleStages; Text[100])
        {
            Caption = 'Suitable Lifecycle Stages';
            ToolTip = 'Specifies which lifecycle stages this food is suitable for.';
            DataClassification = CustomerContent;
        }
        field(56004; PTENutritionalNotes; Text[250])
        {
            Caption = 'Nutritional Notes';
            ToolTip = 'Specifies nutritional information relevant to creature care.';
            DataClassification = CustomerContent;
        }
        field(56005; PTEIsSupplement; Boolean)
        {
            Caption = 'Is Supplement';
            ToolTip = 'Specifies whether this item is a dietary supplement.';
            DataClassification = CustomerContent;
        }
        field(56006; PTESupplementType; Text[100])
        {
            Caption = 'Supplement Type';
            ToolTip = 'Specifies the type of supplement (calcium, vitamin, mineral, etc.).';
            DataClassification = CustomerContent;
        }
        field(56007; PTEStorageRequirements; Text[250])
        {
            Caption = 'Storage Requirements';
            ToolTip = 'Specifies special storage requirements for this creature food item.';
            DataClassification = CustomerContent;
        }
    }
}
