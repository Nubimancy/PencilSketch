namespace Nimbus.CoreFoundation.Commerce.Rules;

/// <summary>
/// List page for Commerce Rules
/// </summary>
page 80030 CommerceRulesList
{
    Caption = 'Commerce Rules';
    PageType = List;
    SourceTable = CommerceRules;
    CardPageId = CommerceRulesCard;
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(DefaultTariffPercentage; Rec.DefaultTariffPercentage)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default tariff percentage.';
                }
                field(RequiresMerchantLicense; Rec.RequiresMerchantLicense)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether a merchant license is required.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether these rules are blocked.';
                }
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
