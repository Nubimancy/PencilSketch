namespace Nubimancy.Manufacturing.Setup;

page 83000 "Manufacturing Setup"
{
    Caption = 'Manufacturing Setup';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Manufacturing Setup";
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Production Order Nos."; Rec."Production Order Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for production orders.';
                }
                field("Custom Order Nos."; Rec."Custom Order Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for custom orders.';
                }
                field("Quality Test Nos."; Rec."Quality Test Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series to use for quality tests.';
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Work Center"; Rec."Default Work Center")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default work center for production operations.';
                }
                field("Default Quality Profile"; Rec."Default Quality Profile")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default quality control profile to apply to production.';
                }
            }
            group(Options)
            {
                Caption = 'Options';

                field("Enable Retail Integration"; Rec."Enable Retail Integration")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether retail integration features are enabled.';
                }
                field("Auto-Post Production Output"; Rec."Auto-Post Production Output")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether production output is automatically posted upon completion.';
                }
                field("Require Quality Approval"; Rec."Require Quality Approval")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether quality approval is required before completing production orders.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec."Primary Key" := '';
            Rec.Insert();
        end;
    end;
}
