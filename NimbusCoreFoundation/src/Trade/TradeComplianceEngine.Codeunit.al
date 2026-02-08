namespace Nubimancy.CoreFoundation.Trade;

codeunit 80030 TradeComplianceEngine
{
    /// Validates a sales line against trade restrictions for the destination realm.
    /// Returns the validation result and logs the check in the audit trail.
    procedure ValidateSalesLine(DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; HeroCode: Code[20]): Enum ValidationResult
    var
        IntEvents: Codeunit IntegrationEvents;
        Result: Enum ValidationResult;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeValidateSalesLine(DocumentNo, CountryRegionCode, ItemCategoryCode, Quantity, HeroCode, IsHandled);
        if IsHandled then
            exit(ValidationResult::Passed);

        // Check hero ethical restrictions first (stricter overlay)
        Result := CheckEthicalRestrictions(HeroCode, ItemCategoryCode);
        IntEvents.OnAfterCheckEthicalRestrictions(HeroCode, ItemCategoryCode, Result);
        if Result <> ValidationResult::Passed then begin
            LogComplianceCheck(1, DocumentNo, CountryRegionCode, ItemCategoryCode, "Restriction Type"::EthicalBlock, Result);
            exit(Result);
        end;

        // Check legal trade restrictions
        Result := CheckTradeRestrictions(CountryRegionCode, ItemCategoryCode, Quantity);
        IntEvents.OnAfterCheckTradeRestrictions(CountryRegionCode, ItemCategoryCode, Quantity, Result);
        LogComplianceCheck(1, DocumentNo, CountryRegionCode, ItemCategoryCode, GetMatchedRestrictionType(CountryRegionCode, ItemCategoryCode), Result);
        exit(Result);
    end;

    local procedure CheckTradeRestrictions(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal): Enum ValidationResult
    var
        TradeRestriction: Record "Trade Restriction";
    begin
        TradeRestriction.SetRange("Country/Region Code", CountryRegionCode);
        TradeRestriction.SetRange("Item Category Code", ItemCategoryCode);
        TradeRestriction.SetRange(Active, true);
        TradeRestriction.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        TradeRestriction.SetFilter("Expiry Date", '%1|%2..', 0D, Today());
        TradeRestriction.SetLoadFields("Restriction Type", "Quantity Limit");

        if not TradeRestriction.FindSet() then
            exit(ValidationResult::Passed); // No restrictions, passed

        repeat
            case TradeRestriction."Restriction Type" of
                TradeRestriction."Restriction Type"::Prohibited:
                    exit(ValidationResult::Blocked);
                TradeRestriction."Restriction Type"::PermitRequired:
                    exit(ValidationResult::PendingApproval);
                TradeRestriction."Restriction Type"::QuantityLimited:
                    if (TradeRestriction."Quantity Limit" > 0) and (Quantity > TradeRestriction."Quantity Limit") then
                        exit(ValidationResult::Blocked); // Exceeds limit
                TradeRestriction."Restriction Type"::WarningOnly:
                    exit(ValidationResult::Warning);
            end;
        until TradeRestriction.Next() = 0;

        exit(ValidationResult::Passed);
    end;

    local procedure CheckEthicalRestrictions(HeroCode: Code[20]; ItemCategoryCode: Code[20]): Enum ValidationResult
    var
        HeroEthicalRestriction: Record "Hero Ethical Restriction";
    begin
        if HeroCode = '' then
            exit(ValidationResult::Passed);

        HeroEthicalRestriction.SetRange("Hero Code", HeroCode);
        HeroEthicalRestriction.SetRange("Item Category Code", ItemCategoryCode);
        HeroEthicalRestriction.SetRange(Active, true);
        HeroEthicalRestriction.SetLoadFields("Restriction Type");

        if HeroEthicalRestriction.FindFirst() then
            case HeroEthicalRestriction."Restriction Type" of
                HeroEthicalRestriction."Restriction Type"::Prohibited,
                HeroEthicalRestriction."Restriction Type"::EthicalBlock:
                    exit(ValidationResult::Blocked);
                HeroEthicalRestriction."Restriction Type"::WarningOnly:
                    exit(ValidationResult::Warning);
            end;

        exit(ValidationResult::Passed);
    end;

    local procedure GetMatchedRestrictionType(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]): Enum "Restriction Type"
    var
        TradeRestriction: Record "Trade Restriction";
    begin
        TradeRestriction.SetRange("Country/Region Code", CountryRegionCode);
        TradeRestriction.SetRange("Item Category Code", ItemCategoryCode);
        TradeRestriction.SetRange(Active, true);
        TradeRestriction.SetLoadFields("Restriction Type");
        if TradeRestriction.FindFirst() then
            exit(TradeRestriction."Restriction Type");
        exit(TradeRestriction."Restriction Type"::" ");
    end;

    local procedure LogComplianceCheck(DocumentType: Integer; DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; RestrictionType: Enum "Restriction Type"; Result: Enum ValidationResult)
    var
        ComplianceAuditLog: Record "Compliance Audit Log";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogComplianceCheck(DocumentType, DocumentNo, CountryRegionCode, ItemCategoryCode, RestrictionType, Result, IsHandled);
        if IsHandled then
            exit;

        ComplianceAuditLog.Init();
        ComplianceAuditLog."Document Type" := DocumentType;
        ComplianceAuditLog."Document No." := DocumentNo;
        ComplianceAuditLog."Country/Region Code" := CountryRegionCode;
        ComplianceAuditLog."Item Category Code" := ItemCategoryCode;
        ComplianceAuditLog."Restriction Type" := RestrictionType;
        ComplianceAuditLog."Validation Result" := Result.AsInteger();
        ComplianceAuditLog."Validation Date" := CurrentDateTime();
        ComplianceAuditLog."User ID" := CopyStr(UserId(), 1, 50);
        ComplianceAuditLog.Insert(true);
    end;

    /// Returns a user-friendly error message for a blocked restriction.
    procedure GetBlockingMessage(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; HeroCode: Code[20]): Text
    var
        TradeRestriction: Record "Trade Restriction";
        HeroEthicalRestriction: Record "Hero Ethical Restriction";
        CountryRegion: Record "Country/Region";
        RealmName: Text;
    begin
        if CountryRegion.Get(CountryRegionCode) then
            RealmName := CountryRegion.Name
        else
            RealmName := CountryRegionCode;

        // Check ethical restrictions first
        if HeroCode <> '' then begin
            HeroEthicalRestriction.SetRange("Hero Code", HeroCode);
            HeroEthicalRestriction.SetRange("Item Category Code", ItemCategoryCode);
            HeroEthicalRestriction.SetRange(Active, true);
            if HeroEthicalRestriction.FindFirst() then
                exit(StrSubstNo('%1''s ethical standards prohibit trade in %2', HeroCode, ItemCategoryCode));
        end;

        TradeRestriction.SetRange("Country/Region Code", CountryRegionCode);
        TradeRestriction.SetRange("Item Category Code", ItemCategoryCode);
        TradeRestriction.SetRange(Active, true);
        TradeRestriction.SetLoadFields("Restriction Type");
        if TradeRestriction.FindFirst() then
            exit(StrSubstNo('%1 are %2 in %3', ItemCategoryCode, Format(TradeRestriction."Restriction Type"), RealmName));

        exit('');
    end;
}
