namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;

page 56004 "Creature List"
{
    ApplicationArea = All;
    Caption = 'Creature List';
    PageType = List;
    AboutTitle = 'About Creatures';
    AboutText = 'View all creatures with current health status, lifecycle stage, behavioral state, and breeding eligibility. Each creature is tracked as a resource with species-specific care requirements and conservation priorities.';
    SourceTable = Resource;
    UsageCategory = Lists;
    CardPageId = "Creature Profile Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource number for this creature.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the resource.';
                }
                field("Creature Name"; Rec."Creature Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the individual name of the creature.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species of this creature.';
                }
                field("Lifecycle Stage"; Rec."Lifecycle Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current lifecycle stage.';
                }
                field("Health Status"; Rec."Health Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current health status.';
                }
                field("Behavioral State"; Rec."Behavioral State")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current behavioral state.';
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation priority.';
                }
                field("Breeding Eligible"; Rec."Breeding Eligible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this creature is eligible for breeding.';
                }
            }
        }
    }
}
