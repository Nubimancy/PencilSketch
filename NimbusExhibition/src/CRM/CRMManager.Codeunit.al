namespace Nubimancy.Exhibition.CRM;

using Nubimancy.Exhibition;
using Nubimancy.Exhibition.Setup;
using Nubimancy.Exhibition.Event;
using Microsoft.CRM.Contact;
using Microsoft.CRM.Interaction;

codeunit 82060 CRMManager
{
    var
        TierUpdatedMsg: Label 'Relationship tier for contact %1 has been updated to %2.';
        ClassificationUpdatedMsg: Label 'Patron classification for contact %1 has been updated.';

    procedure CalculateRelationshipTier(ContactNo: Code[20]): Text[50]
    var
        IntEvents: Codeunit IntegrationEvents;
        EventCount: Integer;
        TotalDonations: Decimal;
        TierResult: Text[50];
        IsHandled: Boolean;
    begin
        EventCount := GetContactEventCount(ContactNo);
        TotalDonations := GetTotalDonations(ContactNo);

        IntEvents.OnBeforeCalculateRelationshipTier(ContactNo, EventCount, TotalDonations, TierResult, IsHandled);
        if IsHandled then
            exit(TierResult);

        // Platinum: 10+ events and 10000+ in donations
        if (EventCount >= 10) and (TotalDonations >= 10000) then
            TierResult := 'Platinum'
        else
            // Gold: 5+ events and 5000+ in donations
            if (EventCount >= 5) and (TotalDonations >= 5000) then
                TierResult := 'Gold'
            else
                // Silver: 3+ events or 1000+ in donations
                if (EventCount >= 3) or (TotalDonations >= 1000) then
                    TierResult := 'Silver'
                else
                    TierResult := 'Standard';

        IntEvents.OnAfterCalculateRelationshipTier(ContactNo, EventCount, TotalDonations, TierResult);
        exit(TierResult);
    end;

    procedure UpdatePatronClassification(ContactNo: Code[20])
    var
        IntEvents: Codeunit IntegrationEvents;
        Contact: Record Contact;
        Tier: Text[50];
        OldClassification: Text[50];
        IsHandled: Boolean;
    begin
        if not Contact.Get(ContactNo) then
            exit;

        OldClassification := Contact."Patron Classification";
        Tier := CalculateRelationshipTier(ContactNo);

        IntEvents.OnBeforeUpdatePatronClassification(ContactNo, Tier, IsHandled);
        if IsHandled then
            exit;

        case Tier of
            'Platinum':
                begin
                    Contact."Relationship Tier" := Contact."Relationship Tier"::Platinum;
                    Contact."Patron Classification" := Contact."Patron Classification"::"Major Patron";
                end;
            'Gold':
                begin
                    Contact."Relationship Tier" := Contact."Relationship Tier"::Gold;
                    Contact."Patron Classification" := Contact."Patron Classification"::"Supporting Patron";
                end;
            'Silver':
                begin
                    Contact."Relationship Tier" := Contact."Relationship Tier"::Silver;
                    Contact."Patron Classification" := Contact."Patron Classification"::"Contributing Patron";
                end;
            else begin
                Contact."Relationship Tier" := Contact."Relationship Tier"::Bronze;
                Contact."Patron Classification" := Contact."Patron Classification"::"General Patron";
            end;
        end;

        Contact.Modify(true);
        Message(TierUpdatedMsg, ContactNo, Tier);

        IntEvents.OnAfterUpdatePatronClassification(Contact, OldClassification);
    end;

    procedure GetContactEventCount(ContactNo: Code[20]): Integer
    var
        RegistrationEntry: Record "Registration Entry";
    begin
        RegistrationEntry.SetRange("Participant Contact No.", ContactNo);
        RegistrationEntry.SetRange("Registration Status", RegistrationEntry."Registration Status"::Confirmed);
        exit(RegistrationEntry.Count());
    end;

    procedure GetTotalDonations(ContactNo: Code[20]): Decimal
    var
        InteractionLogEntry: Record "Interaction Log Entry";
        TotalAmount: Decimal;
    begin
        InteractionLogEntry.SetRange("Contact No.", ContactNo);
        InteractionLogEntry.SetRange("Interaction Type", InteractionLogEntry."Interaction Type"::Donation);
        InteractionLogEntry.SetLoadFields("Cost (LCY)");
        if InteractionLogEntry.FindSet() then
            repeat
                TotalAmount += InteractionLogEntry."Cost (LCY)";
            until InteractionLogEntry.Next() = 0;
        exit(TotalAmount);
    end;
}
