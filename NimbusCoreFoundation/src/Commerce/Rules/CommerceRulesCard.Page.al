namespace Nimbus.CoreFoundation.Commerce.Rules;

using Nimbus.CoreFoundation.Commerce.Restrictions;

/// <summary>
/// Card page for Commerce Rules
/// </summary>
page 80031 CommerceRulesCard
{
    Caption = 'Commerce Rules Card';
    PageType = Card;
    SourceTable = CommerceRules;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the commerce rules code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description.';
                }
                field(ApplicableCityCode; Rec.ApplicableCityCode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city where these rules apply.';
                }
                field(CulturalAffinity; Rec.CulturalAffinity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural affinity.';
                }
            }
            group(Requirements)
            {
                Caption = 'Requirements';

                field(RequiresMerchantLicense; Rec.RequiresMerchantLicense)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a merchant license is required.';
                }
                field(RequiresCustomsInspection; Rec.RequiresCustomsInspection)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether customs inspection is required.';
                }
                field(RequiresCulturalApproval; Rec.RequiresCulturalApproval)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether cultural approval is required.';
                }
            }
            group(Fees)
            {
                Caption = 'Fees & Tariffs';

                field(DefaultTariffPercentage; Rec.DefaultTariffPercentage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default tariff percentage.';
                }
                field(ProcessingFeeAmount; Rec.ProcessingFeeAmount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the processing fee amount.';
                }
            }
            group(Limits)
            {
                Caption = 'Limits';

                field(MaxDailyTradeValue; Rec.MaxDailyTradeValue)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum daily trade value.';
                }
                field(RequiresTradeValueApproval; Rec.RequiresTradeValueApproval)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether trade value approval is required.';
                }
            }
            group(Schedule)
            {
                Caption = 'Business Schedule';

                field(BusinessHoursStart; Rec.BusinessHoursStart)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the business hours start time.';
                }
                field(BusinessHoursEnd; Rec.BusinessHoursEnd)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the business hours end time.';
                }
                field(RestrictedDays; Rec.RestrictedDays)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies days when trade is restricted.';
                }
            }
            group(Status)
            {
                Caption = 'Status';

                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether these rules are blocked.';
                }
            }
            part(Restrictions; TradeRestrictionSubpage)
            {
                Caption = 'Trade Restrictions';
                ApplicationArea = All;
                SubPageLink = CommerceRulesCode = field(Code);
            }
        }
        area(factboxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Restrictions)
            {
                Caption = 'Trade Restrictions';
                Image = EntriesList;
                RunObject = page TradeRestrictionList;
                RunPageLink = CommerceRulesCode = field(Code);
                ToolTip = 'View trade restrictions for these commerce rules.';
                ApplicationArea = All;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Restrictions_Promoted; Restrictions)
                {
                }
            }
        }
    }
}
