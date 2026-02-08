namespace Nubimancy.PatronAuction.Compliance;

page 57050 "Standing Order List"
{
    Caption = 'Standing Order List';
    PageType = List;
    AboutTitle = 'About Standing Orders';
    AboutText = 'Manage recurring component orders from institutional buyers, including quantity tracking, delivery schedules, compliance verification, and ethical restriction checks. Ensures sustainable and compliant ongoing trade relationships.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Standing Order";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the entry number.';
                }
                field("Buyer No."; Rec."Buyer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the institutional buyer.';
                }
                field("Buyer Name"; Rec."Buyer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the buyer name.';
                }
                field("Species Code"; Rec."Species Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the species.';
                }
                field("Component Type"; Rec."Component Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the component type.';
                }
                field("Quantity Per Period"; Rec."Quantity Per Period")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity per period.';
                }
                field("Delivery Frequency"; Rec."Delivery Frequency")
                {
                    ApplicationArea = All;
                }
                field("Next Delivery Date"; Rec."Next Delivery Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next delivery date.';
                }
                field("Quantity Fulfilled"; Rec."Quantity Fulfilled")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies quantity fulfilled.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the status.';
                }
                field("Compliance Verified"; Rec."Compliance Verified")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether compliance is verified.';
                }
                field("Ethical Restriction Check"; Rec."Ethical Restriction Check")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies ethical restriction check result.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(VerifyCompliance)
            {
                Caption = 'Verify Compliance';
                ToolTip = 'Verifies trade compliance for the selected standing order.';
                ApplicationArea = All;
                Image = Approve;

                trigger OnAction()
                var
                    ComplianceIntegration: Codeunit "Trade Compliance Integration";
                    ComplianceVerifiedMsg: Label 'Compliance verified for standing order %1.', Comment = '%1 = Entry No.';
                    ComplianceCheckFailedMsg: Label 'Compliance check failed for standing order %1. See Ethical Restriction Check field.', Comment = '%1 = Entry No.';
                begin
                    if ComplianceIntegration.ValidateStandingOrderCompliance(Rec) then
                        Message(ComplianceVerifiedMsg, Rec."Entry No.")
                    else
                        Message(ComplianceCheckFailedMsg, Rec."Entry No.");
                end;
            }
        }
    }
}
