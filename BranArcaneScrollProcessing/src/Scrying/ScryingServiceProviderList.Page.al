namespace Nubimancy.ArcaneScroll.Scrying;

page 51004 "Scrying Service Provider List"
{
    Caption = 'Scrying Service Provider List';
    PageType = List;
    AboutTitle = 'About Scrying Service Providers';
    AboutText = 'Manage scrying service providers for inventory verification. Track accuracy ratings, scrying frequency, scheduled dates, and total scryings performed for reliable inventory updates.';
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Scrying Service Provider";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Accuracy Rating"; Rec."Accuracy Rating")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the accuracy rating.';
                }
                field("Accuracy Percentage"; Rec."Accuracy Percentage")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the measured accuracy percentage.';
                }
                field("Scrying Frequency Days"; Rec."Scrying Frequency Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scrying frequency in days.';
                }
                field("Last Scrying Date"; Rec."Last Scrying Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the last scrying.';
                }
                field("Next Scheduled Date"; Rec."Next Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled scrying date.';
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the provider is active.';
                }
                field("Total Scryings Performed"; Rec."Total Scryings Performed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total scryings performed.';
                }
            }
        }
    }
}
