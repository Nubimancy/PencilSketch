namespace Nubimancy.Manufacturing.CustomOrder;

page 83042 "Custom Order Spec List"
{
    Caption = 'Custom Order Specifications';
    PageType = ListPart;
    SourceTable = "Custom Order Specification";
    ApplicationArea = All;
    AutoSplitKey = true;

    layout
    {
        area(Content)
        {
            repeater(Specifications)
            {
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Specification Type"; Rec."Specification Type")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                }
                field(Mandatory; Rec.Mandatory)
                {
                    ApplicationArea = All;
                }
                field(Verified; Rec.Verified)
                {
                    ApplicationArea = All;
                }
                field("Verified Date"; Rec."Verified Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(VerifyAll)
            {
                ApplicationArea = All;
                Caption = 'Verify All';
                ToolTip = 'Mark all specifications as verified.';
                Image = Approve;

                trigger OnAction()
                var
                    CustomOrderSpec: Record "Custom Order Specification";
                begin
                    CurrPage.SetSelectionFilter(CustomOrderSpec);
                    if CustomOrderSpec.FindSet() then
                        repeat
                            CustomOrderSpec.Verified := true;
                            CustomOrderSpec.Modify(true);
                        until CustomOrderSpec.Next() = 0;

                    CurrPage.Update(false);
                end;
            }
        }
    }
}
