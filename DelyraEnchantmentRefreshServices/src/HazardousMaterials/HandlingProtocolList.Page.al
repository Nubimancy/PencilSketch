namespace Nubimancy.EnchantRefresh.HazardousMaterials;

page 60062 HandlingProtocolList
{
    ApplicationArea = All;
    Caption = 'Handling Protocols';
    PageType = List;
    AboutTitle = 'Configure dangerous material handling protocols';
    AboutText = 'Define the required handling steps, containment type, and specialist certification for each dangerous material class. These protocols are checked when confirming refresh orders that involve hazardous components.';
    SourceTable = HandlingProtocol;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Protocol Code"; Rec.ProtocolCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the protocol code.';
                }
                field("Danger Class"; Rec.DangerClass)
                {
                    ApplicationArea = All;
                    StyleExpr = DangerStyleExpr;
                    ToolTip = 'Specifies the danger classification this protocol covers.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the protocol description.';
                }
                field("Containment Type"; Rec.ContainmentType)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the required containment type.';
                }
                field("Specialist Certification Required"; Rec.SpecialistCertificationRequired)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the certification code required of the assigned enchanter.';
                }
                field("Required Steps"; Rec.RequiredSteps)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the mandatory handling steps.';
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
        DangerStyleExpr: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.DangerClass of
            Rec.DangerClass::ExtremeDanger,
            Rec.DangerClass::ContainedCurse:
                DangerStyleExpr := 'Unfavorable';
            Rec.DangerClass::Volatile:
                DangerStyleExpr := 'Attention';
            else
                DangerStyleExpr := 'Standard';
        end;
    end;
}
