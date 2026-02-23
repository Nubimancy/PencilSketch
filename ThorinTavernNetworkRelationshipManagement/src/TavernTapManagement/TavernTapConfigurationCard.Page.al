namespace Nubimancy.TavernNetwork.TavernTapManagement;

using Nubimancy.TavernNetwork.TavernProfile;

page 63054 TavernTapConfigurationCard
{
    ApplicationArea = 'Nubimancy-Distribution';
    Caption = 'Tavern Tap Configuration';
    PageType = Card;
    SourceTable = TavernTapConfiguration;
    AboutTitle = 'About Tavern Tap Configuration';
    AboutText = 'Record the tap setup for a tavern — which ales are on which taps, their serving temperatures, and cleaning schedules. Use Serving Best Practices to access standardised serving guidance per ale type.';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(ConfigurationNo.; Rec.ConfigurationNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the unique tap configuration identifier.';
                }
                field(TavernNo.; Rec.TavernNo.)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the tavern this configuration applies to.';
                }
                field(TavernName; Rec.TavernName)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the tavern name.';
                }
                field(NumberOfTaps; Rec.NumberOfTaps)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the total number of ale taps at this tavern.';
                }
                field(ConfiguredDate; Rec.ConfiguredDate)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the date this configuration was recorded.';
                }
                field(ConfiguredBy; Rec.ConfiguredBy)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    ToolTip = 'Specifies the user who recorded this configuration.';
                }
            }
            group(NotesGroup)
            {
                Caption = 'Notes';

                field(Notes; Rec.Notes)
                {
                    ApplicationArea = 'Nubimancy-Distribution';
                    MultiLine = true;
                    ToolTip = 'Specifies notes about the tap equipment or setup.';
                }
            }
            part(TapLines; TavernTapLineSubpage)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Tap Lines';
                SubPageLink = ConfigurationNo. = field(ConfigurationNo.);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(TavernProfile)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Tavern Profile';
                Image = Customer;
                RunObject = page TavernProfileCard;
                RunPageLink = "No." = field(TavernNo.);
                ToolTip = 'Open the tavern profile card for this tavern.';
            }
            action(ServingBestPractices)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Serving Best Practices';
                Image = ItemQualityGroup;
                RunObject = page ServingBestPracticeList;
                ToolTip = 'Open the Serving Best Practices list to review serving guidelines for all ale types.';
            }
        }
        area(Processing)
        {
            action(MarkAllCleaned)
            {
                ApplicationArea = 'Nubimancy-Distribution';
                Caption = 'Mark All Taps Cleaned';
                Image = Refresh;
                ToolTip = 'Set today as the Last Cleaned Date for all tap lines in this configuration.';

                trigger OnAction()
                var
                    TapLine: Record TavernTapLine;
                begin
                    TapLine.SetRange(ConfigurationNo., Rec.ConfigurationNo.);
                    if TapLine.FindSet(true) then
                        repeat
                            TapLine.LastCleanedDate := Today();
                            TapLine.Modify(true);
                        until TapLine.Next() = 0;
                    CurrPage.Update(false);
                    Message(AllTapsCleanedMsg);
                end;
            }
        }
    }

    var
        AllTapsCleanedMsg: Label 'All tap lines have been marked as cleaned today.';
}
