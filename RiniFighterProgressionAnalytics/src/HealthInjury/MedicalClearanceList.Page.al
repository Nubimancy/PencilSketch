namespace Nubimancy.FighterProgression.HealthInjury;

page 54004 "Medical Clearance List"
{
    ApplicationArea = All;
    Caption = 'Medical Clearances';
    PageType = List;
    AboutTitle = 'Track Fighter Medical Clearances';
    AboutText = 'Manage healer sign-offs, clearance status, arena restrictions, and follow-up requirements for fighter health monitoring and safe competition approval.';
    SourceTable = "Medical Clearance";
    UsageCategory = Lists;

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
                field("Fighter Resource No."; Rec."Fighter Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the fighter resource number.';
                }
                field("Injury Record Entry No."; Rec."Injury Record Entry No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the related injury record.';
                }
                field("Clearance Date"; Rec."Clearance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the clearance date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the clearance status.';
                    StyleExpr = StatusStyle;
                }
                field("Healer Name"; Rec."Healer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the healer name.';
                }
                field("Healer Sign-Off"; Rec."Healer Sign-Off")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the healer signed off.';
                }
                field("Sign-Off Date"; Rec."Sign-Off Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sign-off date.';
                }
                field("Restriction Description"; Rec."Restriction Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies any restrictions.';
                }
                field("Restricted Arena Codes"; Rec."Restricted Arena Codes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies restricted arena codes.';
                }
                field("Restriction End Date"; Rec."Restriction End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when restrictions expire.';
                }
                field("Follow-Up Required"; Rec."Follow-Up Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether follow-up is required.';
                }
                field("Follow-Up Date"; Rec."Follow-Up Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the follow-up date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    var
        StatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Cleared:
                StatusStyle := 'Favorable';
            Rec.Status::Restricted:
                StatusStyle := 'Ambiguous';
            Rec.Status::Suspended:
                StatusStyle := 'Unfavorable';
            else
                StatusStyle := 'Standard';
        end;
    end;
}
