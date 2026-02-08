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

    procedure CalculateRelationshipTier(ContactNo: Code[20]): Enum RelationshipTier
    var
        IntEvents: Codeunit IntegrationEvents;
        ExhibitionSetup: Record ExhibitionSetup;
        EventCount: Integer;
        TotalDonations: Decimal;
        TierResult: Enum RelationshipTier;
        TierResultText: Text[50];
        IsHandled: Boolean;
    begin
        EventCount := GetContactEventCount(ContactNo);
        TotalDonations := GetTotalDonations(ContactNo);

        // Integration event for backward compatibility (uses Text parameter)
        IntEvents.OnBeforeCalculateRelationshipTier(ContactNo, EventCount, TotalDonations, TierResultText, IsHandled);
        if IsHandled then begin
            // Convert text result to enum for backward compatibility
            case TierResultText of
                'Platinum':
                    exit(TierResult::Platinum);
                'Gold':
                    exit(TierResult::Gold);
                'Silver':
                    exit(TierResult::Silver);
                else
                    exit(TierResult::Bronze);
            end;
        end;

        ExhibitionSetup.Get();

        // Platinum: Check thresholds from setup
        if (EventCount >= ExhibitionSetup.PlatinumEventThreshold) and (TotalDonations >= ExhibitionSetup.PlatinumDonationThreshold) then
            TierResult := TierResult::Platinum
        else
            // Gold: Check thresholds from setup
            if (EventCount >= ExhibitionSetup.GoldEventThreshold) and (TotalDonations >= ExhibitionSetup.GoldDonationThreshold) then
                TierResult := TierResult::Gold
            else
                // Silver: Check thresholds from setup
                if (EventCount >= ExhibitionSetup.SilverEventThreshold) or (TotalDonations >= ExhibitionSetup.SilverDonationThreshold) then
                    TierResult := TierResult::Silver
                else
                    TierResult := TierResult::Bronze;

        // Convert back to text for integration event
        TierResultText := Format(TierResult);
        IntEvents.OnAfterCalculateRelationshipTier(ContactNo, EventCount, TotalDonations, TierResultText);
        exit(TierResult);
    end;

    procedure UpdatePatronClassification(ContactNo: Code[20])
    var
        IntEvents: Codeunit IntegrationEvents;
        Contact: Record Contact;
        NewTier: Enum RelationshipTier;
        OldTier: Enum RelationshipTier;
        TierText: Text[50];
        IsHandled: Boolean;
    begin
        if not Contact.Get(ContactNo) then
            exit;

        OldTier := Contact."Relationship Tier";
        NewTier := CalculateRelationshipTier(ContactNo);

        // Integration event for backward compatibility
        TierText := Format(NewTier);
        IntEvents.OnBeforeUpdatePatronClassification(ContactNo, TierText, IsHandled);
        if IsHandled then
            exit;

        // Update the single relationship tier field
        Contact."Relationship Tier" := NewTier;

        // Update obsolete PatronClassification field for backward compatibility
        case NewTier of
            NewTier::Platinum:
                Contact."Patron Classification" := Contact."Patron Classification"::"Major Patron";
            NewTier::Gold:
                Contact."Patron Classification" := Contact."Patron Classification"::"Supporting Patron";
            NewTier::Silver:
                Contact."Patron Classification" := Contact."Patron Classification"::"Contributing Patron";
            NewTier::Bronze:
                Contact."Patron Classification" := Contact."Patron Classification"::"General Patron";
        end;

        Contact.Modify(true);
        Message(TierUpdatedMsg, ContactNo, Format(NewTier));

        // Integration event for backward compatibility
        TierText := Format(OldTier);
        IntEvents.OnAfterUpdatePatronClassification(Contact, TierText);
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
