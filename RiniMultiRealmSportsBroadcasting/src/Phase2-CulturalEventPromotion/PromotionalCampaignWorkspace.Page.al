namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.SportsBroadcasting.Enums;

page 55201 "Promotional Campaign Workspace"
{
    Caption = 'Promotional Campaign Workspace';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Promotional Campaign";
    Editable = true;

    layout
    {
        area(Content)
        {
            repeater(Campaigns)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for this promotional campaign.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of the promotional campaign.';
                }
                field("Campaign Status"; Rec."Campaign Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the campaign.';
                }
                field("Target City Code"; Rec."Target City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city this campaign targets.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event this campaign promotes.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date of the promotional campaign.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date of the promotional campaign.';
                }
                field("Cultural Validation Passed"; Rec."Cultural Validation Passed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the campaign content has passed cultural validation.';
                }
                field("Validation Error"; Rec."Validation Error")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural validation error message.';
                }
                field("Include Tavern Network"; Rec."Include Tavern Network")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to distribute via Thorin''s tavern network.';
                }
                field("Distribution Delay Days"; Rec."Distribution Delay Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a delay in days before distributing to this city.';
                }
                field("Estimated Reach"; Rec."Estimated Reach")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the estimated audience reach.';
                }
                field("Actual Reach"; Rec."Actual Reach")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual measured audience reach.';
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

    actions
    {
        area(Processing)
        {
            action(ValidateCulture)
            {
                Caption = 'Validate Cultural Rules';
                ToolTip = 'Validates the promotional content against the target city''s cultural rules.';
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Validator: Codeunit "Cultural Promotion Validator";
                begin
                    if Validator.ValidateCampaign(Rec) then
                        Message('Cultural validation passed for campaign %1.', Rec.Code)
                    else
                        Message('Cultural validation failed: %1', Rec."Validation Error");
                    CurrPage.Update(false);
                end;
            }
            action(SuggestDelay)
            {
                Caption = 'Suggest Distribution Delay';
                ToolTip = 'Suggests a distribution delay based on the target city''s mourning periods.';
                ApplicationArea = All;
                Image = CalculateCalendar;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    Validator: Codeunit "Cultural Promotion Validator";
                    DelayDays: Integer;
                begin
                    DelayDays := Validator.SuggestDelay(Rec."Target City Code");
                    if DelayDays > 0 then begin
                        Rec."Distribution Delay Days" := DelayDays;
                        Rec.Modify(true);
                        Message('Suggested delay: %1 days to respect mourning period.', DelayDays);
                    end else
                        Message('No distribution delay needed for this city.');
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
