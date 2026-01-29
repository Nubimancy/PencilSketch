namespace Nubimancy.SportsBroadcasting.Promotion;

page 55010 "Promotional Campaign Workspace"
{
    Caption = 'Promotional Campaign Workspace';
    PageType = Document;
    SourceTable = "Promotional Campaign";
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique identifier for this promotional campaign.';
                }
                field("Campaign Name"; Rec."Campaign Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of this promotional campaign.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies a description of this promotional campaign.';
                }
                field("Campaign Type"; Rec."Campaign Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of promotional campaign.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of this campaign.';
                }
            }
            group(Targeting)
            {
                Caption = 'Campaign Targeting';

                field("Multi-City Campaign"; Rec."Multi-City Campaign")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this campaign targets multiple cities.';
                }
                field("Target City Code"; Rec."Target City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city this campaign targets.';
                    Editable = not Rec."Multi-City Campaign";
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start date for this campaign.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end date for this campaign.';
                }
            }
            group(RelatedContent)
            {
                Caption = 'Related Content';

                field("Related Event No."; Rec."Related Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event this campaign promotes.';
                }
                field("Related Tournament Code"; Rec."Related Tournament Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the tournament this campaign promotes.';
                }
            }
            group(PromotionContent)
            {
                Caption = 'Promotion Content';

                field(ContentField; PromotionContentText)
                {
                    ApplicationArea = All;
                    Caption = 'Content';
                    ToolTip = 'Specifies the content for this promotional campaign.';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        Rec.SetContent(PromotionContentText);
                    end;
                }
            }
            group(Distribution)
            {
                Caption = 'Distribution Settings';

                field("Include Tavern Network"; Rec."Include Tavern Network")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether to distribute via tavern network.';
                }
                field("Tavern Watch Party"; Rec."Tavern Watch Party")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this campaign includes tavern watch parties.';
                }
            }
            group(CulturalValidation)
            {
                Caption = 'Cultural Validation';

                field("Cultural Validation Status"; Rec."Cultural Validation Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this campaign passed cultural validation.';
                    Editable = false;
                }
                field("Validation Notes"; Rec."Validation Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies notes from cultural validation.';
                    Editable = false;
                    MultiLine = true;
                }
            }
            part(CityTargets; "Campaign City Targets Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Campaign No." = field("Campaign No.");
                Visible = Rec."Multi-City Campaign";
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ValidateCultural)
            {
                ApplicationArea = All;
                Caption = 'Validate Cultural Rules';
                ToolTip = 'Validate this campaign against city cultural rules.';
                Image = Validate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Validator: Codeunit "Cultural Promotion Validator";
                begin
                    if Validator.ValidateCampaign(Rec) then
                        Message('Campaign passed cultural validation.')
                    else
                        Message('Campaign failed cultural validation. Review validation notes for details.');

                    CurrPage.Update(false);
                end;
            }
            action(GetCityGuidance)
            {
                ApplicationArea = All;
                Caption = 'Get City Content Guidance';
                ToolTip = 'Get content suggestions based on city cultural preferences.';
                Image = Suggest;

                trigger OnAction()
                var
                    City: Record City;
                    Validator: Codeunit "Cultural Promotion Validator";
                    Suggestion: Text;
                begin
                    if Rec."Target City Code" = '' then begin
                        Message('Please select a target city first.');
                        exit;
                    end;

                    if City.Get(Rec."Target City Code") then begin
                        Suggestion := Validator.SuggestCitySpecificContent(City, Rec."Campaign Type");
                        Message('Content Guidance for %1:\%2', City."City Name", Suggestion);
                    end;
                end;
            }
            action(MarkApproved)
            {
                ApplicationArea = All;
                Caption = 'Mark Approved';
                ToolTip = 'Mark this campaign as approved for distribution.';
                Image = Approve;

                trigger OnAction()
                begin
                    if Rec."Cultural Validation Status" <> Rec."Cultural Validation Status"::Passed then begin
                        if not Confirm('Campaign has not passed cultural validation. Approve anyway?', false) then
                            exit;
                    end;

                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify();
                    CurrPage.Update(false);
                    Message('Campaign marked as approved.');
                end;
            }
            action(Activate)
            {
                ApplicationArea = All;
                Caption = 'Activate Campaign';
                ToolTip = 'Activate this campaign for distribution.';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Rec.Status <> Rec.Status::Approved then begin
                        Error('Campaign must be approved before activation.');
                    end;

                    Rec.Status := Rec.Status::Active;
                    Rec.Modify();
                    CurrPage.Update(false);
                    Message('Campaign activated.');
                end;
            }
        }
    }

    var
        PromotionContentText: Text;

    trigger OnAfterGetRecord()
    begin
        PromotionContentText := Rec.GetContent();
    end;
}
