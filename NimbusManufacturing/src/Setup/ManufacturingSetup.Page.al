namespace Nubimancy.Manufacturing.Setup;

page 83000 ManufacturingSetup
{
    Caption = 'Manufacturing Setup';
    PageType = Card;
    AboutTitle = 'About Manufacturing Setup';
    AboutText = 'Configure system-wide settings for Nimbus Manufacturing module. Manage number series, default values for work centers and quality profiles, and enable features like retail integration and quality approvals.';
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
                }
                field("Custom Order Nos."; Rec."Custom Order Nos.")
                {
                    ApplicationArea = All;
                }
                field("Quality Test Nos."; Rec."Quality Test Nos.")
                {
                    ApplicationArea = All;
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Work Center"; Rec."Default Work Center")
                {
                    ApplicationArea = All;
                }
                field("Default Quality Profile"; Rec."Default Quality Profile")
                {
                    ApplicationArea = All;
                }
            }
            group(CustomOrders)
            {
                Caption = 'Custom Orders';

                field("Default Deposit Percentage"; Rec."Default Deposit Percentage")
                {
                    ApplicationArea = All;
                }
                field("Min. Custom Order Amount"; Rec."Min. Custom Order Amount")
                {
                    ApplicationArea = All;
                }
            }
            group(Production)
            {
                Caption = 'Production';

                field("Min. Priority Rating"; Rec."Min. Priority Rating")
                {
                    ApplicationArea = All;
                }
                field("Max. Priority Rating"; Rec."Max. Priority Rating")
                {
                    ApplicationArea = All;
                }
            }
            group(Enchantment)
            {
                Caption = 'Enchantment';

                field("Min. Enchantment Level"; Rec."Min. Enchantment Level")
                {
                    ApplicationArea = All;
                }
                field("Max. Enchantment Level"; Rec."Max. Enchantment Level")
                {
                    ApplicationArea = All;
                }
            }
            group(Quality)
            {
                Caption = 'Quality';

                field("Quality Pass Threshold %"; Rec."Quality Pass Threshold %")
                {
                    ApplicationArea = All;
                }
                field("Critical Defect Threshold"; Rec."Critical Defect Threshold")
                {
                    ApplicationArea = All;
                }
            }
            group(Options)
            {
                Caption = 'Options';

                field("Enable Retail Integration"; Rec."Enable Retail Integration")
                {
                    ApplicationArea = All;
                }
                field("Auto-Post Production Output"; Rec."Auto-Post Production Output")
                {
                    ApplicationArea = All;
                }
                field("Require Quality Approval"; Rec."Require Quality Approval")
                {
                    ApplicationArea = All;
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
