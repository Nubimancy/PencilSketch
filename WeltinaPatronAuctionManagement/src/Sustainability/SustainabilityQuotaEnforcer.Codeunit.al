namespace Nubimancy.PatronAuction.Sustainability;

using Nubimancy.PatronAuction.Patronage;

codeunit 57010 "Sustainability Quota Enforcer"
{
    /// <summary>
    /// Validates whether a proposed harvesting operation is within quota limits.
    /// Blocks over-quota harvesting and provides detailed status messages.
    /// </summary>

    procedure ValidateHarvesting(SpeciesCode: Code[20]; ComponentType: Text[50]; Quantity: Decimal; HarvestDate: Date): Boolean
    var
        HarvestingQuota: Record "Harvesting Quota";
        ConservationSponsorship: Record "Conservation Sponsorship";
        RemainingQty: Decimal;
        HarvestingProhibitedErr: Label 'Harvesting is prohibited for %1. Conservation priority: %2.', Comment = '%1 = Species Code, %2 = Conservation Priority';
        HarvestingQuotaExceededErr: Label 'Harvesting quota exceeded for %1 %2: %3/%4 in current period (ending %5). Reduce quantity to %6 or request quota adjustment.', Comment = '%1 = Species Code, %2 = Component Type, %3 = Quantity Harvested + Quantity, %4 = Quota Limit, %5 = Period End Date, %6 = Remaining Qty';
        NoHarvestingQuotaDefinedErr: Label 'No harvesting quota defined for %1 %2 in the current period. Define a quota before harvesting.', Comment = '%1 = Species Code, %2 = Component Type';
        ViewQuotaLbl: Label 'View Quota';
        CheckConservationStatusLbl: Label 'Check Conservation Status';
        ErrInfo: ErrorInfo;
    begin
        // Check for prohibited species
        HarvestingQuota.SetRange("Species Code", SpeciesCode);
        HarvestingQuota.SetRange("Component Type", ComponentType);
        HarvestingQuota.SetFilter("Period Start Date", '<=%1', HarvestDate);
        HarvestingQuota.SetFilter("Period End Date", '>=%1', HarvestDate);
        if HarvestingQuota.FindFirst() then begin
            if HarvestingQuota.Prohibited then begin
                ErrInfo.Message := StrSubstNo(HarvestingProhibitedErr,
                    SpeciesCode, HarvestingQuota."Conservation Priority");
                ErrInfo.DetailedMessage := 'This species is under conservation protection and harvesting is prohibited.';
                ErrInfo.AddAction(ViewQuotaLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowQuotaCard');
                ErrInfo.AddAction(CheckConservationStatusLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowConservationStatus');
                Error(ErrInfo);
            end;

            RemainingQty := HarvestingQuota."Quota Limit" - HarvestingQuota."Quantity Harvested";
            if Quantity > RemainingQty then begin
                ErrInfo.Message := StrSubstNo(HarvestingQuotaExceededErr,
                    SpeciesCode, ComponentType,
                    HarvestingQuota."Quantity Harvested" + Quantity,
                    HarvestingQuota."Quota Limit",
                    HarvestingQuota."Period End Date",
                    RemainingQty);
                ErrInfo.DetailedMessage := 'The requested quantity would exceed the harvesting quota for this period.';
                ErrInfo.AddAction(ViewQuotaLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowQuotaCard');
                ErrInfo.AddAction(CheckConservationStatusLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowConservationStatus');
                Error(ErrInfo);
            end;

            exit(true);
        end;

        ErrInfo.Message := StrSubstNo(NoHarvestingQuotaDefinedErr,
            SpeciesCode, ComponentType);
        ErrInfo.DetailedMessage := 'A harvesting quota must be defined for the period before any harvesting can occur.';
        ErrInfo.AddAction(ViewQuotaLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowQuotaCard');
        Error(ErrInfo);
    end;

    procedure ValidateCreatureHarvesting(CreatureCode: Code[20]; SpeciesCode: Code[20]; ComponentType: Text[50]; Quantity: Decimal; HarvestDate: Date): Boolean
    var
        ConservationSponsorship: Record "Conservation Sponsorship";
        PatronSponsoredErr: Label '%1 is patron-sponsored by %2. Harvesting prohibited per sponsorship agreement.', Comment = '%1 = Creature Code, %2 = Patron Name';
        CheckConservationStatusLbl: Label 'Check Conservation Status';
        ErrInfo: ErrorInfo;
    begin
        // Check for patron-sponsored creature restrictions
        ConservationSponsorship.SetRange("Creature Code", CreatureCode);
        ConservationSponsorship.SetRange("Harvesting Restriction", true);
        ConservationSponsorship.SetRange(Status, ConservationSponsorship.Status::Active);
        if ConservationSponsorship.FindFirst() then begin
            ErrInfo.Message := StrSubstNo(PatronSponsoredErr,
                CreatureCode, ConservationSponsorship."Patron Name");
            ErrInfo.DetailedMessage := 'This creature is protected by a patron sponsorship agreement that prohibits harvesting.';
            ErrInfo.AddAction(CheckConservationStatusLbl, Codeunit::"Sustainability Quota Enforcer", 'ShowConservationStatus');
            Error(ErrInfo);
        end;

        exit(ValidateHarvesting(SpeciesCode, ComponentType, Quantity, HarvestDate));
    end;

    procedure UpdateQuotaStatus(var HarvestingQuota: Record "Harvesting Quota")
    var
        UsageRatio: Decimal;
    begin
        if HarvestingQuota."Quota Limit" = 0 then begin
            HarvestingQuota."Quota Status" := HarvestingQuota."Quota Status"::"Within Limits";
            exit;
        end;

        UsageRatio := HarvestingQuota."Quantity Harvested" / HarvestingQuota."Quota Limit";

        case true of
            HarvestingQuota."Quantity Harvested" > HarvestingQuota."Quota Limit":
                HarvestingQuota."Quota Status" := HarvestingQuota."Quota Status"::Exceeded;
            UsageRatio >= 1:
                HarvestingQuota."Quota Status" := HarvestingQuota."Quota Status"::"At Limit";
            UsageRatio >= 0.8:
                HarvestingQuota."Quota Status" := HarvestingQuota."Quota Status"::"Near Limit";
            else
                HarvestingQuota."Quota Status" := HarvestingQuota."Quota Status"::"Within Limits";
        end;
    end;

    procedure AdjustQuota(var HarvestingQuota: Record "Harvesting Quota"; NewLimit: Decimal; Reason: Text[250])
    begin
        if HarvestingQuota."Original Limit" = 0 then
            HarvestingQuota."Original Limit" := HarvestingQuota."Quota Limit";

        HarvestingQuota."Quota Limit" := NewLimit;
        HarvestingQuota."Adjustment Reason" := Reason;
        UpdateQuotaStatus(HarvestingQuota);
        HarvestingQuota.Modify(true);
    end;

    procedure RecordHarvesting(var HarvestingLog: Record "Harvesting Log")
    var
        HarvestingQuota: Record "Harvesting Quota";
    begin
        // Find matching quota
        HarvestingQuota.SetRange("Species Code", HarvestingLog."Species Code");
        HarvestingQuota.SetRange("Component Type", HarvestingLog."Component Type");
        HarvestingQuota.SetFilter("Period Start Date", '<=%1', HarvestingLog."Harvest Date");
        HarvestingQuota.SetFilter("Period End Date", '>=%1', HarvestingLog."Harvest Date");
        if HarvestingQuota.FindFirst() then begin
            HarvestingLog."Quota Entry No." := HarvestingQuota."Entry No.";
            HarvestingQuota."Quantity Harvested" += HarvestingLog.Quantity;
            UpdateQuotaStatus(HarvestingQuota);
            HarvestingQuota.Modify(true);
        end;
    end;
}
