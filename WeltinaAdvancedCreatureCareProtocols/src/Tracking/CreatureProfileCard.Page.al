namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;

page 56003 "Creature Profile Card"
{
    ApplicationArea = All;
    Caption = 'Creature Profile Card';
    PageType = Card;
    AboutTitle = 'About Creature Profiles';
    AboutText = 'Detailed individual creature information including lifecycle status, health metrics, behavioral state, origin provenance, reproductive status, and medical history. Essential for comprehensive creature care and conservation tracking.';
    SourceTable = Resource;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
            }
            group(LifecycleStatus)
            {
                Caption = 'Lifecycle & Status';

                field("Lifecycle Stage"; Rec."Lifecycle Stage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current lifecycle stage of the creature.';
                }
                field("Health Status"; Rec."Health Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current health status of the creature.';
                }
                field("Behavioral State"; Rec."Behavioral State")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current behavioral state of the creature.';
                }
                field("Conservation Priority"; Rec."Conservation Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the conservation priority of this creature species.';
                }
                field("Stress Level"; Rec."Stress Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current stress level indicator (0-10).';
                }
                field("Temperament"; Rec."Temperament")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the general temperament of the creature.';
                }
            }
            group(Origins)
            {
                Caption = 'Origin & Provenance';

                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of birth or hatch date of the creature.';
                }
                field("Date Acquired"; Rec."Date Acquired")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when this creature was acquired.';
                }
                field("Acquisition Method"; Rec."Acquisition Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how the creature was acquired.';
                }
                field("Origin Provenance"; Rec."Origin Provenance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the provenance and origin history of the creature.';
                }
                field("Gender"; Rec."Gender")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gender of the creature.';
                }
            }
            group(Reproductive)
            {
                Caption = 'Reproductive Status';

                field("Breeding Eligible"; Rec."Breeding Eligible")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this creature is eligible for breeding programs.';
                }
                field("Reproductive Status"; Rec."Reproductive Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current reproductive status of the creature.';
                }
            }
            group(Medical)
            {
                Caption = 'Medical';

                field("Chronic Conditions"; Rec."Chronic Conditions")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any chronic health conditions this creature has.';
                }
                field("Last Vet Exam Date"; Rec."Last Vet Exam Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the most recent veterinary examination.';
                }
                field("Medical Clearance"; Rec."Medical Clearance")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this creature has current medical clearance.';
                }
            }
        }
    }
}
