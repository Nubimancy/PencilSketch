namespace Nubimancy.CoreFoundation.Lunar;

table 80044 IngredientAvailability
{
    Caption = 'Ingredient Availability';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(10; ItemNo.; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the ingredient item.';
        }
        field(11; ItemDescription; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Editable = false;
            ToolTip = 'Specifies the description of the ingredient.';
        }
        field(20; RequiredMoonType; Enum "Moon Type")
        {
            Caption = 'Required Moon Type';
            ToolTip = 'Specifies which moon phase cycle affects this ingredient''s availability.';
        }
        field(21; RequiredPhase; Enum "Cycle Phase")
        {
            Caption = 'Required Phase';
            ToolTip = 'Specifies the moon phase during which this ingredient is available or optimal.';
        }
        field(30; AvailabilityStatus; Option)
        {
            Caption = 'Availability Status';
            OptionMembers = Unknown,Available,Limited,Unavailable,Optimal;
            OptionCaption = 'Unknown,Available,Limited,Unavailable,Optimal';
            ToolTip = 'Specifies the current availability status based on lunar conditions.';
        }
        field(40; NextAvailableDate; Date)
        {
            Caption = 'Next Available Date';
            ToolTip = 'Specifies when this ingredient will next become available.';
        }
        field(50; HarvestWindow(Days); Integer)
        {
            Caption = 'Harvest Window (Days)';
            MinValue = 0;
            ToolTip = 'Specifies how many days the harvest window lasts around the optimal phase.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemKey; "Item No.")
        {
        }
    }
}
