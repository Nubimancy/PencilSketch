namespace Nubimancy.CreatureCare.Feeding;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

table 56008 "Feeding Record"
{
    Caption = 'Feeding Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this feeding record.';
            AutoIncrement = true;
        }
        field(2; "Resource No."; Code[20])
        {
            Caption = 'Resource No.';
            ToolTip = 'Specifies the resource number of the creature.';
            TableRelation = Resource."No.";
        }
        field(3; "Species Code"; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the creature.';
            TableRelation = "Species Profile"."Species Code";
        }
        field(10; "Feeding Date"; Date)
        {
            Caption = 'Feeding Date';
            ToolTip = 'Specifies the date of the feeding.';
        }
        field(11; "Feeding Time"; Time)
        {
            Caption = 'Feeding Time';
            ToolTip = 'Specifies the time of the feeding.';
        }
        field(12; "Meal Number"; Integer)
        {
            Caption = 'Meal Number';
            ToolTip = 'Specifies which meal of the day this is.';
        }
        field(20; "Diet Type"; Text[100])
        {
            Caption = 'Diet Type';
            ToolTip = 'Specifies the type of diet provided.';
        }
        field(21; "Food Item"; Text[100])
        {
            Caption = 'Food Item';
            ToolTip = 'Specifies the specific food item provided.';
        }
        field(22; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of food provided.';
        }
        field(23; "Unit of Measure"; Text[20])
        {
            Caption = 'Unit of Measure';
            ToolTip = 'Specifies the unit of measure for the quantity.';
        }
        field(30; "Consumption Status"; Text[50])
        {
            Caption = 'Consumption Status';
            ToolTip = 'Specifies the consumption status (full, partial, refused).';
        }
        field(31; "Consumption Percentage"; Decimal)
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
        field(41; "Special Care Notes"; Text[250])
        {
            Caption = 'Special Care Notes';
            ToolTip = 'Specifies any special care notes for this feeding.';
        }
        field(50; "Lifecycle Stage"; Enum "Lifecycle Stage")
        {
            Caption = 'Lifecycle Stage';
            ToolTip = 'Specifies the lifecycle stage of the creature at feeding time.';
        }
        field(51; "Health Adjusted"; Boolean)
        {
            Caption = 'Health Adjusted';
            ToolTip = 'Specifies whether the feeding was adjusted for health conditions.';
        }
        field(60; "Fed By"; Text[100])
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
