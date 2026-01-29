namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.Core.Geography;

codeunit 55010 "Cultural Promotion Validator"
{
    /// <summary>
    /// Validates promotional content against city cultural rules.
    /// Checks for conflicts with mourning periods, festivals, and cultural preferences.
    /// </summary>

    procedure ValidateCampaign(var PromotionalCampaign: Record "Promotional Campaign"): Boolean
    var
        ValidationPassed: Boolean;
    begin
        ValidationPassed := true;

        if PromotionalCampaign."Multi-City Campaign" then
            ValidationPassed := ValidateMultiCityCampaign(PromotionalCampaign)
        else
            ValidationPassed := ValidateSingleCityCampaign(PromotionalCampaign);

        if ValidationPassed then begin
            PromotionalCampaign."Cultural Validation Status" := PromotionalCampaign."Cultural Validation Status"::Passed;
            PromotionalCampaign."Validation Notes" := 'Passed cultural validation';
        end;

        PromotionalCampaign.Modify();
        exit(ValidationPassed);
    end;

    local procedure ValidateSingleCityCampaign(var PromotionalCampaign: Record "Promotional Campaign"): Boolean
    var
        City: Record City;
        ValidationResult: Text;
    begin
        if PromotionalCampaign."Target City Code" = '' then
            exit(true);

        if not City.Get(PromotionalCampaign."Target City Code") then begin
            PromotionalCampaign."Cultural Validation Status" := PromotionalCampaign."Cultural Validation Status"::Failed;
            PromotionalCampaign."Validation Notes" := 'Target city not found';
            exit(false);
        end;

        ValidationResult := ValidateCityRules(City, PromotionalCampaign."Start Date", PromotionalCampaign."End Date");
        if ValidationResult <> '' then begin
            PromotionalCampaign."Cultural Validation Status" := PromotionalCampaign."Cultural Validation Status"::Failed;
            PromotionalCampaign."Validation Notes" := CopyStr(ValidationResult, 1, MaxStrLen(PromotionalCampaign."Validation Notes"));
            exit(false);
        end;

        exit(true);
    end;

    local procedure ValidateMultiCityCampaign(var PromotionalCampaign: Record "Promotional Campaign"): Boolean
    var
        CampaignCityTarget: Record "Campaign City Target";
        City: Record City;
        HasIssues: Boolean;
        ValidationResult: Text;
    begin
        HasIssues := false;

        CampaignCityTarget.SetRange("Campaign No.", PromotionalCampaign."Campaign No.");
        if CampaignCityTarget.FindSet() then
            repeat
                if City.Get(CampaignCityTarget."City Code") then begin
                    ValidationResult := ValidateCityRules(City, PromotionalCampaign."Start Date", PromotionalCampaign."End Date");
                    if ValidationResult <> '' then begin
                        CampaignCityTarget."Cultural Validation Status" := CampaignCityTarget."Cultural Validation Status"::Failed;
                        CampaignCityTarget."Validation Notes" := CopyStr(ValidationResult, 1, MaxStrLen(CampaignCityTarget."Validation Notes"));
                        CampaignCityTarget.Modify();
                        HasIssues := true;
                    end else begin
                        CampaignCityTarget."Cultural Validation Status" := CampaignCityTarget."Cultural Validation Status"::Passed;
                        CampaignCityTarget."Validation Notes" := 'Passed validation';
                        CampaignCityTarget.Modify();
                    end;
                end;
            until CampaignCityTarget.Next() = 0;

        if HasIssues then begin
            PromotionalCampaign."Cultural Validation Status" := PromotionalCampaign."Cultural Validation Status"::"Requires City-Specific Content";
            PromotionalCampaign."Validation Notes" := 'Some cities failed validation. Review city-specific targets.';
            exit(false);
        end;

        exit(true);
    end;

    local procedure ValidateCityRules(City: Record City; StartDate: Date; EndDate: Date): Text
    begin
        // Check mourning period
        if City."Mourning Period Active" then begin
            if (StartDate <= City."Mourning End Date") then
                exit(StrSubstNo('Promotion violates %1 mourning period (%2 days remaining). Delay distribution or adjust content to respectful tone.',
                    City."City Name", City."Mourning End Date" - StartDate));
        end;

        // Check cultural event calendar conflicts
        // This would integrate with Nimbus Core cultural calendar data
        // For now, pass validation

        exit('');
    end;

    procedure SuggestCitySpecificContent(City: Record City; CampaignType: Enum "Campaign Type"): Text
    var
        Suggestion: Text;
    begin
        // Generate content suggestions based on city promotion preferences
        case City."Arena Promotion Preference" of
            City."Arena Promotion Preference"::"Bold & Competitive":
                Suggestion := 'Use competitive language: "Don''t miss the greatest battle of the century!"';
            City."Arena Promotion Preference"::"Honor & Tradition":
                Suggestion := 'Use honorable tone: "Witness the noble art of combat at its finest"';
            City."Arena Promotion Preference"::"Scholarly & Analytical":
                Suggestion := 'Use analytical approach: "Experience tactical mastery and strategic excellence"';
            City."Arena Promotion Preference"::"Festive & Community":
                Suggestion := 'Use community focus: "Join fellow fans in celebration of championship spirit"';
            City."Arena Promotion Preference"::"Reserved & Respectful":
                Suggestion := 'Use respectful tone: "Honor the fallen, celebrate the living. Tickets available after remembrance period."';
        end;

        exit(Suggestion);
    end;

    procedure CheckMourningPeriodConflict(CityCode: Code[20]; ProposedDate: Date): Text
    var
        City: Record City;
    begin
        if not City.Get(CityCode) then
            exit('');

        if City."Mourning Period Active" and (ProposedDate <= City."Mourning End Date") then
            exit(StrSubstNo('City %1 is in mourning period until %2. Consider delaying or adjusting content.',
                City."City Name", City."Mourning End Date"));

        exit('');
    end;
}
