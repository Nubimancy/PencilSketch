namespace Nubimancy.CoreFoundation.Trade;

codeunit 80030 TradeComplianceEngine
{
    /// Validates a sales line against trade restrictions for the destination realm.
    /// Returns the validation result and logs the check in the audit trail.
    procedure ValidateSalesLine(DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal; HeroCode: Code[20]): Integer
    var
        IntEvents: Codeunit IntegrationEvents;
        ValidationResult: Integer;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeValidateSalesLine(DocumentNo, CountryRegionCode, ItemCategoryCode, Quantity, HeroCode, IsHandled);
        if IsHandled then
            exit(0);

        // Check hero ethical restrictions first (stricter overlay)
        ValidationResult := CheckEthicalRestrictions(HeroCode, ItemCategoryCode);
        IntEvents.OnAfterCheckEthicalRestrictions(HeroCode, ItemCategoryCode, ValidationResult);
        if ValidationResult <> 0 then begin
            LogComplianceCheck(1, DocumentNo, CountryRegionCode, ItemCategoryCode, "Restriction Type"::EthicalBlock, ValidationResult);
            exit(ValidationResult);
        end;

        // Check legal trade restrictions
        ValidationResult := CheckTradeRestrictions(CountryRegionCode, ItemCategoryCode, Quantity);
        IntEvents.OnAfterCheckTradeRestrictions(CountryRegionCode, ItemCategoryCode, Quantity, ValidationResult);
        LogComplianceCheck(1, DocumentNo, CountryRegionCode, ItemCategoryCode, GetMatchedRestrictionType(CountryRegionCode, ItemCategoryCode), ValidationResult);
        exit(ValidationResult);
    end;

    local procedure CheckTradeRestrictions(CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; Quantity: Decimal): Integer
    var
        TradeRestriction: Record "Trade Restriction";
    begin
        // 0 = Passed, 1 = Blocked, 2 = Warning, 3 = PendingApproval
        TradeRestriction.SetRange("Country/Region Code", CountryRegionCode);
        TradeRestriction.SetRange("Item Category Code", ItemCategoryCode);
        TradeRestriction.SetRange(Active, true);
        TradeRestriction.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        TradeRestriction.SetFilter("Expiry Date", '%1|%2..', 0D, Today());
        TradeRestriction.SetLoadFields("Restriction Type", "Quantity Limit");

        if not TradeRestriction.FindSet() then
            exit(0); // No restrictions, passed

        repeat
            case TradeRestriction."Restriction Type" of
                TradeRestriction."Restriction Type"::Prohibited:
                    exit(1); // Blocked
                TradeRestriction."Restriction Type"::PermitRequired:
                    exit(3); // Pending Approval
                TradeRestriction."Restriction Type"::QuantityLimited:
                    if (TradeRestriction."Quantity Limit" > 0) and (Quantity > TradeRestriction."Quantity Limit") then
                        exit(1); // Blocked - exceeds limit
                TradeRestriction."Restriction Type"::WarningOnly:
                    exit(2); // Warning
            end;
        until TradeRestriction.Next() = 0;

        exit(0);
    end;

    local procedure CheckEthicalRestrictions(HeroCode: Code[20]; ItemCategoryCode: Code[20]): Integer
    var
        HeroEthicalRestriction: Record "Hero Ethical Restriction";
    begin
        if HeroCode = '' then
            exit(0);

        HeroEthicalRestriction.SetRange("Hero Code", HeroCode);
        HeroEthicalRestriction.SetRange("Item Category Code", ItemCategoryCode);
        HeroEthicalRestriction.SetRange(Active, true);
        HeroEthicalRestriction.SetLoadFields("Restriction Type");

        if HeroEthicalRestriction.FindFirst() then
            case HeroEthicalRestriction."Restriction Type" of
                HeroEthicalRestriction."Restriction Type"::Prohibited,
                HeroEthicalRestriction."Restriction Type"::EthicalBlock:
                    exit(1); // Blocked
                HeroEthicalRestriction."Restriction Type"::WarningOnly:
                    exit(2); // Warning
            end;

        exit(0);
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

    local procedure LogComplianceCheck(DocumentType: Integer; DocumentNo: Code[20]; CountryRegionCode: Code[10]; ItemCategoryCode: Code[20]; RestrictionType: Enum "Restriction Type"; ValidationResult: Integer)
    var
        ComplianceAuditLog: Record "Compliance Audit Log";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeLogComplianceCheck(DocumentType, DocumentNo, CountryRegionCode, ItemCategoryCode, RestrictionType, ValidationResult, IsHandled);
        if IsHandled then
            exit;

        ComplianceAuditLog.Init();
        ComplianceAuditLog."Document Type" := DocumentType;
        ComplianceAuditLog."Document No." := DocumentNo;
        ComplianceAuditLog."Country/Region Code" := CountryRegionCode;
        ComplianceAuditLog."Item Category Code" := ItemCategoryCode;
        ComplianceAuditLog."Restriction Type" := RestrictionType;
        ComplianceAuditLog."Validation Result" := ValidationResult;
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
