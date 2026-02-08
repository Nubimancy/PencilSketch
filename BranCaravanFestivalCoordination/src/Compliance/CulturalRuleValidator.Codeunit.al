namespace Nubimancy.CaravanFestival.Compliance;

using Nubimancy.CaravanFestival.MarketAnalysis;
using Microsoft.Sales.Document;

codeunit 52010 CulturalRuleValidator
{
    var
        ProhibitedErr: Label '%1 prohibited in %2 (cultural rule #%3).', Comment = '%1 = Item/Category, %2 = Realm/City, %3 = Rule No.';
        PermitRequiredMsg: Label 'Permit required for %1 in %2 (cultural rule #%3).', Comment = '%1 = Item/Category, %2 = Realm/City, %3 = Rule No.';
        CustomsClearanceMsg: Label 'Customs clearance required at %1 border (%2-day delay, %3 gold fee).', Comment = '%1 = Realm, %2 = Days, %3 = Fee';
        ComplianceApprovedTxt: Label 'No restrictions found.';

    /// <summary>
    /// Validates a sales order against cultural compliance rules.
    /// Returns true if compliant, false if blocked.
    /// </summary>
    procedure ValidateSalesOrder(var SalesHeader: Record "Sales Header"): Boolean
    var
        SalesLine: Record "Sales Line";
        ComplianceRule: Record "Cultural Compliance Rule";
        IsCompliant: Boolean;
    begin
        IsCompliant := true;

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetLoadFields("No.", "Item Category Code");
        if SalesLine.FindSet() then
            repeat
                if not ValidateItemCompliance(
                    SalesHeader."Sell-to Country/Region Code",
                    '',
                    SalesLine."No.",
                    SalesLine."Item Category Code",
                    "Compliance Document Type"::"Sales Order",
                    SalesHeader."No.")
                then
                    IsCompliant := false;
            until SalesLine.Next() = 0;

        SalesHeader."Compliance Check Date" := CurrentDateTime();
        if IsCompliant then
            SalesHeader."Cultural Compliance Status" := "Compliance Status"::Compliant
        else
            SalesHeader."Cultural Compliance Status" := "Compliance Status"::Failed;
        SalesHeader.Modify(true);

        exit(IsCompliant);
    end;

    /// <summary>
    /// Validates a specific item against cultural compliance rules for a realm/city.
    /// Logs the result and returns true if compliant.
    /// </summary>
    procedure ValidateItemCompliance(CountryRegionCode: Code[10]; CityCode: Code[20]; ItemNo: Code[20]; ItemCategoryCode: Code[20]; DocumentType: Enum "Compliance Document Type"; DocumentNo: Code[20]): Boolean
    var
        ComplianceRule: Record "Cultural Compliance Rule";
        ComplianceLog: Record "Compliance Check Log";
    begin
        ComplianceRule.SetRange("Country/Region Code", CountryRegionCode);
        ComplianceRule.SetRange(Active, true);
        ComplianceRule.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        ComplianceRule.SetFilter("Expiry Date", '%1|%2..', 0D, Today());

        // Check city-specific rules first
        if CityCode <> '' then begin
            ComplianceRule.SetRange("City Code", CityCode);
            if FindBlockingRule(ComplianceRule, ItemNo, ItemCategoryCode) then begin
                LogComplianceCheck(DocumentType, DocumentNo, "Compliance Status"::Blocked,
                    ComplianceRule."Rule No.", CountryRegionCode, CityCode,
                    ItemNo, ItemCategoryCode,
                    StrSubstNo(ProhibitedErr, ItemCategoryCode, CityCode, ComplianceRule."Rule No."));
                exit(false);
            end;
        end;

        // Check realm-wide rules
        ComplianceRule.SetRange("City Code", '');
        if FindBlockingRule(ComplianceRule, ItemNo, ItemCategoryCode) then begin
            LogComplianceCheck(DocumentType, DocumentNo, "Compliance Status"::Blocked,
                ComplianceRule."Rule No.", CountryRegionCode, CityCode,
                ItemNo, ItemCategoryCode,
                StrSubstNo(ProhibitedErr, ItemCategoryCode, CountryRegionCode, ComplianceRule."Rule No."));
            exit(false);
        end;

        // Compliant
        LogComplianceCheck(DocumentType, DocumentNo, "Compliance Status"::Compliant,
            '', CountryRegionCode, CityCode,
            ItemNo, ItemCategoryCode, ComplianceApprovedTxt);
        exit(true);
    end;

    local procedure FindBlockingRule(var ComplianceRule: Record "Cultural Compliance Rule"; ItemNo: Code[20]; ItemCategoryCode: Code[20]): Boolean
    begin
        ComplianceRule.SetRange(Prohibited, true);

        // Check item-specific rules
        ComplianceRule.SetRange("Item No.", ItemNo);
        ComplianceRule.SetRange("Item Category Code");
        if ComplianceRule.FindFirst() then
            exit(true);

        // Check category-level rules
        ComplianceRule.SetRange("Item No.", '');
        ComplianceRule.SetRange("Item Category Code", ItemCategoryCode);
        if ComplianceRule.FindFirst() then
            exit(true);

        // Check blanket rules (all items)
        ComplianceRule.SetRange("Item Category Code", '');
        if ComplianceRule.FindFirst() then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Checks for customs clearance requirements on a route segment crossing a realm border.
    /// Returns customs fee and delay information.
    /// </summary>
    procedure CheckCustomsClearance(CountryRegionCode: Code[10]; var CustomsFee: Decimal; var DelayDays: Integer): Boolean
    var
        ComplianceRule: Record "Cultural Compliance Rule";
    begin
        CustomsFee := 0;
        DelayDays := 0;

        ComplianceRule.SetRange("Country/Region Code", CountryRegionCode);
        ComplianceRule.SetRange("Customs Clearance Required", true);
        ComplianceRule.SetRange(Active, true);
        ComplianceRule.SetFilter("Effective Date", '%1|..%2', 0D, Today());
        ComplianceRule.SetFilter("Expiry Date", '%1|%2..', 0D, Today());

        ComplianceRule.SetLoadFields("Customs Fee", "Customs Delay Days");
        if ComplianceRule.FindSet() then begin
            repeat
                CustomsFee += ComplianceRule."Customs Fee";
                if ComplianceRule."Customs Delay Days" > DelayDays then
                    DelayDays := ComplianceRule."Customs Delay Days";
            until ComplianceRule.Next() = 0;
            exit(true);
        end;

        exit(false);
    end;

    local procedure LogComplianceCheck(DocumentType: Enum "Compliance Document Type"; DocumentNo: Code[20]; Status: Enum "Compliance Status"; RuleNo: Code[20]; CountryRegionCode: Code[10]; CityCode: Code[20]; ItemNo: Code[20]; ItemCategoryCode: Code[20]; ReasonText: Text[250])
    var
        ComplianceLog: Record "Compliance Check Log";
    begin
        ComplianceLog.Init();
        ComplianceLog."Document Type" := DocumentType;
        ComplianceLog."Document No." := DocumentNo;
        ComplianceLog."Check Date" := CurrentDateTime();
        ComplianceLog."Checked By" := CopyStr(UserId(), 1, MaxStrLen(ComplianceLog."Checked By"));
        ComplianceLog."Compliance Status" := Status;
        ComplianceLog."Rule No." := RuleNo;
        ComplianceLog."Country/Region Code" := CountryRegionCode;
        ComplianceLog."City Code" := CityCode;
        ComplianceLog."Item No." := ItemNo;
        ComplianceLog."Item Category Code" := ItemCategoryCode;
        ComplianceLog.Reason := ReasonText;
        ComplianceLog.Insert(true);
    end;
}
