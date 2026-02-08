namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

page 64010 "Shared Convoy Coordinator"
{
    Caption = 'Shared Convoy Coordinator';
    PageType = Document;
    AboutTitle = 'About Shared Convoy Coordination';
    AboutText = 'Coordinate shared convoys between Thorin ale deliveries and Bran scroll shipments. Manage cost allocation, guild assignments, routes, and security levels for cross-hero logistics.';
    SourceTable = "Shared Convoy Schedule";
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Convoy No."; Rec."Convoy No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the convoy number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the convoy status.';
                }
            }
            group(Route)
            {
                Caption = 'Route';
                field("Origin Location Code"; Rec."Origin Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the origin location.';
                }
                field("Destination Location Code"; Rec."Destination Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the destination.';
                }
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the route plan.';
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule';
                field("Departure Date"; Rec."Departure Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the departure date.';
                }
                field("Expected Arrival Date"; Rec."Expected Arrival Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected arrival.';
                }
                field("Actual Arrival Date"; Rec."Actual Arrival Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual arrival.';
                }
            }
            group(ThorinCargo)
            {
                Caption = 'Thorin Cargo';
                field("Thorin Volume (Barrels)"; Rec."Thorin Volume (Barrels)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Thorin barrel volume.';
                }
                field("Thorin Weight (lbs)"; Rec."Thorin Weight (lbs)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Thorin cargo weight.';
                }
                field("Thorin Cost Allocation"; Rec."Thorin Cost Allocation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Thorin cost allocation.';
                }
            }
            group(BranCargo)
            {
                Caption = 'Bran Cargo';
                field("Bran Volume (Crates)"; Rec."Bran Volume (Crates)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Bran crate volume.';
                }
                field("Bran Weight (lbs)"; Rec."Bran Weight (lbs)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Bran cargo weight.';
                }
                field("Bran Cost Allocation"; Rec."Bran Cost Allocation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies Bran cost allocation.';
                }
            }
            group(ConvoyCost)
            {
                Caption = 'Convoy Cost';
                field("Total Convoy Cost"; Rec."Total Convoy Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total convoy cost.';
                }
            }
            group(Security)
            {
                Caption = 'Security';
                field("Shared Security Level"; Rec."Shared Security Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the security level.';
                }
                field("Threat Assessment"; Rec."Threat Assessment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the threat assessment.';
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AllocateCosts)
            {
                Caption = 'Allocate Costs';
                ApplicationArea = All;
                ToolTip = 'Allocate costs between Thorin and Bran.';
                Image = Allocate;

                trigger OnAction()
                var
                    CostAllocator: Codeunit "Shared Logistics Cost Allocator";
                begin
                    CostAllocator.AllocateConvoyCosts(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(AssignGuilds)
            {
                Caption = 'Assign Guild Members';
                ApplicationArea = All;
                ToolTip = 'Assign Alebound Courier and Caravan Captain to this convoy.';
                Image = ResourceGroup;

                trigger OnAction()
                var
                    GuildAssignmentMsg: Label 'Guild assignment for convoy: %1', Comment = '%1 = Convoy No.';
                begin
                    Message(GuildAssignmentMsg, Rec."Convoy No.");
                end;
            }
            action(ConfirmConvoy)
            {
                Caption = 'Confirm Convoy';
                ApplicationArea = All;
                ToolTip = 'Confirm the convoy schedule.';
                Image = Approve;

                trigger OnAction()
                var
                    ConvoyConfirmedMsg: Label 'Convoy %1 confirmed.', Comment = '%1 = Convoy No.';
                begin
                    Rec.Status := Rec.Status::Confirmed;
                    Rec.Modify(true);
                    Message(ConvoyConfirmedMsg, Rec."Convoy No.");
                end;
            }
        }
        area(Navigation)
        {
            action(ViewCostAllocations)
            {
                Caption = 'View Cost Allocations';
                ApplicationArea = All;
                ToolTip = 'View detailed cost allocations.';
                Image = CostBudget;

                trigger OnAction()
                var
                    CostAllocation: Record "Shared Logistics Cost Allocation";
                begin
                    CostAllocation.SetRange("Convoy No.", Rec."Convoy No.");
                    Page.Run(Page::"Shared Cost Allocation List", CostAllocation);
                end;
            }
            action(ViewGuildAssignments)
            {
                Caption = 'View Guild Assignments';
                ApplicationArea = All;
                ToolTip = 'View guild member assignments.';
                Image = Team;

                trigger OnAction()
                var
                    GuildAssignment: Record "Cross-Guild Assignment";
                begin
                    GuildAssignment.SetRange("Convoy No.", Rec."Convoy No.");
                    Page.Run(Page::"Cross-Guild Assignment List", GuildAssignment);
                end;
            }
        }
    }
}
