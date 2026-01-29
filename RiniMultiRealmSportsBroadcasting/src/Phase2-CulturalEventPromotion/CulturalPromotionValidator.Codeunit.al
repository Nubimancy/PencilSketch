namespace Nubimancy.SportsBroadcasting.Promotion;

using Nubimancy.CoreFoundation.Geographic;
using Nubimancy.SportsBroadcasting.Enums;

codeunit 55301 "Cultural Promotion Validator"
{
    /// Validates a promotional campaign against the cultural rules of the target city.
    /// Returns true if the campaign passes validation.
    procedure ValidateCampaign(var Campaign: Record "Promotional Campaign"): Boolean
    var
        City: Record City;
    begin
        if Campaign."Target City Code" = '' then
            exit(true);

        if not City.Get(Campaign."Target City Code") then
            exit(true);

        // Check mourning period
        if not CheckMourningPeriod(City, Campaign) then
            exit(false);

        // Check festival alignment
        CheckFestivalAlignment(City, Campaign);

        Campaign."Cultural Validation Passed" := true;
        Campaign."Validation Error" := '';
        Campaign.Modify(true);
        exit(true);
    end;

    /// Checks whether the city is in a mourning period during the campaign dates.
    local procedure CheckMourningPeriod(City: Record City; var Campaign: Record "Promotional Campaign"): Boolean
    begin
        if City."Mourning Period End Date" = 0D then
            exit(true);

        if Campaign."Start Date" <= City."Mourning Period End Date" then begin
            Campaign."Cultural Validation Passed" := false;
            Campaign."Validation Error" :=
                StrSubstNo('Promotion violates %1 mourning period (%2 days remaining). Adjust timing or content.',
                    City.Name,
                    City."Mourning Period End Date" - Today());
            Campaign."Campaign Status" := "Campaign Status"::Rejected;
            Campaign.Modify(true);
            exit(false);
        end;

        exit(true);
    end;

    /// Checks if the campaign can align with a festival period for enhanced reach.
    local procedure CheckFestivalAlignment(City: Record City; var Campaign: Record "Promotional Campaign")
    begin
        if City."Festival Start Date" = 0D then
            exit;

        if (Campaign."Start Date" >= City."Festival Start Date") and
           (Campaign."Start Date" <= City."Festival End Date")
        then
            Campaign."Validation Error" := StrSubstNo('Campaign aligns with %1 festival period - enhanced reach expected.', City.Name);
    end;

    /// Suggests a distribution delay to respect mourning periods.
    procedure SuggestDelay(CityCode: Code[20]): Integer
    var
        City: Record City;
    begin
        if not City.Get(CityCode) then
            exit(0);

        if City."Mourning Period End Date" = 0D then
            exit(0);

        if City."Mourning Period End Date" > Today() then
            exit(City."Mourning Period End Date" - Today());

        exit(0);
    end;
}
