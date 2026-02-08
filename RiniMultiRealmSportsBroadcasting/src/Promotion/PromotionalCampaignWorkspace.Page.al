namespace Nubimancy.SportsBroadcasting.Promotion;

page 55010 "Promotional Campaign Workspace"
{
    Caption = 'Promotional Campaign Workspace';
    PageType = Document;
    AboutTitle = 'Create and Manage Promotional Campaigns';
    AboutText = 'Design multi-city promotional campaigns with cultural validation, tavern network distribution, and content targeting for tournament events and fighter narratives.';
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
                }
                field("Campaign Name"; Rec."Campaign Name")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Campaign Type"; Rec."Campaign Type")
                {
                    ApplicationArea = All;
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
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
            }
            group(RelatedContent)
            {
                Caption = 'Related Content';

                field("Related Event No."; Rec."Related Event No.")
                {
                    ApplicationArea = All;
                }
                field("Related Tournament Code"; Rec."Related Tournament Code")
                {
                    ApplicationArea = All;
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
                }
                field("Tavern Watch Party"; Rec."Tavern Watch Party")
                {
                    ApplicationArea = All;
                }
            }
            group(CulturalValidation)
            {
                Caption = 'Cultural Validation';

                field("Cultural Validation Status"; Rec."Cultural Validation Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Validation Notes"; Rec."Validation Notes")
                {
                    ApplicationArea = All;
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
                    CampaignPassedMsg: Label 'Campaign passed cultural validation.';
                    CampaignFailedMsg: Label 'Campaign failed cultural validation. Review validation notes for details.';
                begin
                    if Validator.ValidateCampaign(Rec) then
                        Message(CampaignPassedMsg)
                    else
                        Message(CampaignFailedMsg);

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
                    SelectTargetCityMsg: Label 'Please select a target city first.';
                    ContentGuidanceMsg: Label 'Content Guidance for %1:\%2', Comment = '%1 = City Name, %2 = Suggestion';
                begin
                    if Rec."Target City Code" = '' then begin
                        Message(SelectTargetCityMsg);
                        exit;
                    end;

                    if City.Get(Rec."Target City Code") then begin
                        Suggestion := Validator.SuggestCitySpecificContent(City, Rec."Campaign Type");
                        Message(ContentGuidanceMsg, City."City Name", Suggestion);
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
                var
                    ConfirmApproveQst: Label 'Campaign has not passed cultural validation. Approve anyway?';
                    CampaignApprovedMsg: Label 'Campaign marked as approved.';
                begin
                    if Rec."Cultural Validation Status" <> Rec."Cultural Validation Status"::Passed then begin
                        if not Confirm(ConfirmApproveQst, false) then
                            exit;
                    end;

                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify();
                    CurrPage.Update(false);
                    Message(CampaignApprovedMsg);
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
                var
                    CampaignNotApprovedErr: Label 'Campaign must be approved before activation.';
                    CampaignActivatedMsg: Label 'Campaign activated.';
                    ErrorInfo: ErrorInfo;
                begin
                    if Rec.Status <> Rec.Status::Approved then begin
                        ErrorInfo.Title := 'Campaign Not Approved';
                        ErrorInfo.Message := CampaignNotApprovedErr;
                        ErrorInfo.AddAction('Edit Campaign', Codeunit::"Cultural Promotion Validator", 'EditCampaign');
                        ErrorInfo.AddAction('Change Status', Codeunit::"Cultural Promotion Validator", 'ChangeCampaignStatus');
                        Error(ErrorInfo);
                    end;

                    Rec.Status := Rec.Status::Active;
                    Rec.Modify();
                    CurrPage.Update(false);
                    Message(CampaignActivatedMsg);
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
