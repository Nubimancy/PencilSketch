namespace Nubimancy.Exhibition.CRM;

using Microsoft.Service.Document;

pageextension 82060 "Event Card Exhibition Ext" extends "Service Order"
{
    layout
    {
        addafter(General)
        {
            group(ExhibitionContext)
            {
                Caption = 'Exhibition Context';

                field("Program Type"; Rec."Program Type")
                {
                    ApplicationArea = All;
                    Caption = 'Program Type';
                    ToolTip = 'Specifies the type of educational program associated with this service order.';
                }
                field("Curriculum Code"; Rec."Curriculum Code")
                {
                    ApplicationArea = All;
                    Caption = 'Curriculum Code';
                    ToolTip = 'Specifies the curriculum code for this educational program.';
                }
                field("Institutional Partner"; Rec."Institutional Partner")
                {
                    ApplicationArea = All;
                    Caption = 'Institutional Partner';
                    ToolTip = 'Specifies the name of the institutional partner collaborating on this program.';
                }
                field("Max Enrollment"; Rec."Max Enrollment")
                {
                    ApplicationArea = All;
                    Caption = 'Max Enrollment';
                    ToolTip = 'Specifies the maximum number of participants allowed to enroll in this program.';
                }
            }
        }
    }
}
