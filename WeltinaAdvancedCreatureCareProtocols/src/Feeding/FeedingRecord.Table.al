namespace Nubimancy.CreatureCare.Feeding;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56008 FeedingRecord
{
    Caption = 'Feeding Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this feeding record.';
            AutoIncrement = true;
        }
        field(2; ResourceNo.; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; FeedingDate; Date)
        {
            Caption = 'Feeding Date';
            ToolTip = 'Specifies the date of the feeding.';
        }
        field(11; FeedingTime; Time)
        {
            Caption = 'Feeding Time';
            ToolTip = 'Specifies the time of the feeding.';
        }
        field(12; MealNumber; Integer)
        {
            Caption = 'Meal Number';
            ToolTip = 'Specifies which meal of the day this is.';
        }
        field(20; DietType; Text[100])
        {
            Caption = 'Diet Type';
            ToolTip = 'Specifies the type of diet provided.';
        }
        field(21; FoodItem; Text[100])
        {
            Caption = 'Food Item';
            ToolTip = 'Specifies the specific food item provided.';
        }
        field(22; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of food provided.';
        }
        field(23; UnitofMeasure; Text[20])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the unit of measure for the quantity.';
        }
        field(30; ConsumptionStatus; Text[50])
        {
            Caption = 'Consumption Status';
            ToolTip = 'Specifies the consumption status (full, partial, refused).';
        }
        field(31; ConsumptionPercentage; Decimal)
        {
            Caption = 'Consumption Percentage';
            ToolTip = 'Specifies the percentage of the meal consumed.';
            MinValue = 0;
            MaxValue = 100;
        }
        field(40; "Supplements"; Text[250])
        {
            Caption = 'Supplements';
            ToolTip = 'Specifies any supplements added to the feeding.';
        }
        field(41; SpecialCareNotes; Text[250])
        {
            Caption = 'Special Care Notes';
            ToolTip = 'Specifies any special care notes for this feeding.';
        }
        field(50; LifecycleStage; Enum "Lifecycle Stage")
        {
            Caption = 'Lifecycle Stage';
            ToolTip = 'Specifies the lifecycle stage of the creature at feeding time.';
        }
        field(51; HealthAdjusted; Boolean)
        {
            Caption = 'Health Adjusted';
            ToolTip = 'Specifies whether the feeding was adjusted for health conditions.';
        }
        field(60; FedBy; Text[100])
        {
            Caption = 'Fed By';
            ToolTip = 'Specifies the keeper who performed the feeding.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ResourceDateIdx; "Resource No.", "Feeding Date")
        {
        }
        key(SpeciesDateIdx; "Species Code", "Feeding Date")
        {
        }
    }
}
