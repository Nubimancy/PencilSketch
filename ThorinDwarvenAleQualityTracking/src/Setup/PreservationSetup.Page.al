namespace Nubimancy.AleQuality.Setup;

page 62099 "Preservation Setup"
{
    ApplicationArea = All;
    Caption = 'Preservation Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    AboutTitle = 'About Preservation Setup';
    AboutText = 'Configure preservation thresholds and degradation factors for ale quality tracking. Set the percentage thresholds for different preservation levels and configure degradation rates for different ale categories.';
    SourceTable = "Preservation Setup";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(Thresholds)
            {
                Caption = 'Preservation Thresholds';

                field("Full Threshold %"; Rec."Full Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Full preservation level.';
                }
                field("Good Threshold %"; Rec."Good Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Good preservation level.';
                }
                field("Adequate Threshold %"; Rec."Adequate Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Adequate preservation level.';
                }
                field("Low Threshold %"; Rec."Low Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum preservation percentage for Low preservation level.';
                }
                field("Alert Threshold %"; Rec."Alert Threshold %")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the preservation percentage below which alerts are triggered.';
                }
            }
            group(Degradation)
            {
                Caption = 'Degradation Settings';

                field("Default Degradation Rate"; Rec."Default Degradation Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default degradation rate per day when insufficient measurement data exists.';
                }
            }
            group(AleCategoryFactors)
            {
                Caption = 'Ale Category Degradation Factors';

                field("Herbal Degradation Factor"; Rec."Herbal Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Herbal ale category.';
                }
                field("Fire Brewed Degradation Factor"; Rec."Fire Brewed Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Fire Brewed ale category.';
                }
                field("Ice Ale Degradation Factor"; Rec."Ice Ale Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Ice Ale category.';
                }
                field("Alchemical Degradation Factor"; Rec."Alchemical Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Alchemical ale category.';
                }
                field("Traditional Degradation Factor"; Rec."Traditional Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Traditional ale category.';
                }
                field("Seasonal Degradation Factor"; Rec."Seasonal Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Seasonal ale category.';
                }
                field("Limited Edition Degradation Factor"; Rec."Limited Edition Degradation Factor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the degradation factor for Limited Edition ale category.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
