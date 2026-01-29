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
                    ToolTip = 'Specifies the line number for this specification.';
                    Visible = false;
                }
                field("Specification Type"; Rec."Specification Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of specification for this line.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this specification.';
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value or details of this specification.';
                }
                field(Mandatory; Rec.Mandatory)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this specification is mandatory for the order.';
                }
                field(Verified; Rec.Verified)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this specification has been verified.';
                }
                field("Verified Date"; Rec."Verified Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when this specification was verified.';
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
