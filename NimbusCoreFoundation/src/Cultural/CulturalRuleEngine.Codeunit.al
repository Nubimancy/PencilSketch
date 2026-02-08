namespace Nubimancy.CoreFoundation.Cultural;

using Nubimancy.CoreFoundation.Geographic;

codeunit 80020 "Cultural Rule Engine"
{
    /// Validates a transaction against cultural commerce rules for the given realm and city.
    /// Returns true if the transaction is allowed, false if blocked.
    procedure ValidateTransaction(CountryRegionCode: Code[10]; CityCode: Code[20]; ItemCategoryCode: Code[20]): Boolean
    var
        CommerceRule: Record "Commerce Rule";
    begin
        CommerceRule.SetRange("Country/Region Code", CountryRegionCode);
        CommerceRule.SetFilter("Item Category Code", '%1|%2', ItemCategoryCode, '');
        CommerceRule.SetRange(Blocked, true);
        CommerceRule.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        CommerceRule.SetFilter("Expiry Date", '%1|%2..', 0D, Today());

        // Check city-specific rules first, then realm-wide rules
        CommerceRule.SetRange("City Code", CityCode);
        if CommerceRule.FindFirst() then
            exit(false);

        CommerceRule.SetRange("City Code", '');
        if CommerceRule.FindFirst() then
            exit(false);

        exit(true);
    end;

    /// Returns the blocking commerce rule description if one exists, empty string otherwise.
    procedure GetBlockingRuleDescription(CountryRegionCode: Code[10]; CityCode: Code[20]; ItemCategoryCode: Code[20]): Text[250]
    var
        CommerceRule: Record "Commerce Rule";
    begin
        CommerceRule.SetRange("Country/Region Code", CountryRegionCode);
        CommerceRule.SetFilter("Item Category Code", '%1|%2', ItemCategoryCode, '');
        CommerceRule.SetRange(Blocked, true);
        CommerceRule.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        CommerceRule.SetFilter("Expiry Date", '%1|%2..', 0D, Today());

        CommerceRule.SetRange("City Code", CityCode);
        CommerceRule.SetLoadFields(Description);
        if CommerceRule.FindFirst() then
            exit(CommerceRule.Description);

        CommerceRule.SetRange("City Code", '');
        CommerceRule.SetLoadFields(Description);
        if CommerceRule.FindFirst() then
            exit(CommerceRule.Description);

        exit('');
    end;

    /// Returns the cultural affinity for a given realm and optional city.
    /// City-level affinity overrides realm-level if present.
    procedure GetCulturalAffinity(CountryRegionCode: Code[10]; CityCode: Code[20]): Enum "Cultural Affinity"
    var
        CultureAffinity: Record "Culture Affinity";
    begin
        if CityCode <> '' then begin
            CultureAffinity.SetRange("Country/Region Code", CountryRegionCode);
            CultureAffinity.SetRange("City Code", CityCode);
            CultureAffinity.SetLoadFields("Cultural Affinity");
            if CultureAffinity.FindFirst() then
                exit(CultureAffinity."Cultural Affinity");
        end;

        CultureAffinity.SetRange("Country/Region Code", CountryRegionCode);
        CultureAffinity.SetRange("City Code", '');
        CultureAffinity.SetLoadFields("Cultural Affinity");
        if CultureAffinity.FindFirst() then
            exit(CultureAffinity."Cultural Affinity");

        exit(CultureAffinity."Cultural Affinity"::" ");
    end;
}
