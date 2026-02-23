namespace Nubimancy.EnchantRefresh.HazardousMaterials;

using Nubimancy.EnchantRefresh.Material;
using Nubimancy.EnchantRefresh.Process;

/// <summary>
/// Verifies that the enchanter assigned to a refresh order holds the required certifications
/// for any dangerous materials on that order. Called on order confirmation.
///
/// Certification check logic:
///   1. Identify the item on the refresh order that has a MaterialPotencyRecord with a danger class.
///   2. For materials with DangerousMaterialClass >= Volatile, look up the HandlingProtocol.
///   3. Verify the assigned enchanter holds the SpecialistCertificationRequired.
///   4. If any required certification is missing, raise an error blocking confirmation.
///
/// Integration note: EnchanterHoldsCertification raises OnCheckEnchanterCertification so
/// NimbusCore GuildCertification can plug in real certification data.
/// </summary>
codeunit 60023 MaterialCertificationChecker
{
    var
        EnchanterLacksCertificationErr: Label 'Enchanter %1 does not hold certification "%2" required to handle material "%3" (Danger Class: %4). Assign a qualified enchanter or update certification records before confirming order %5.',
            Comment = '%1 = Enchanter Resource No., %2 = Certification Code, %3 = Item No., %4 = Danger Class, %5 = Order No.';
        NoProtocolDefinedErr: Label 'No handling protocol is defined for danger class "%1" used by material "%2". Define a HandlingProtocol record before confirming orders that include this material.',
            Comment = '%1 = Danger Class, %2 = Item No.';

    /// Checks certifications for all dangerous materials on the given refresh order.
    /// Raises an error if the assigned enchanter is missing any required certification.
    procedure CheckOrderCertifications(RefreshOrder: Record RefreshOrder)
    begin
        if RefreshOrder.AssignedResource = '' then
            exit; // No enchanter assigned yet; order validation handles this separately.

        if RefreshOrder.ItemNo <> '' then
            CheckSingleItemCertification(RefreshOrder, RefreshOrder.ItemNo);
    end;

    /// Checks if a specific item on a refresh order requires hazardous handling certification
    /// and whether the assigned enchanter holds that certification.
    procedure CheckSingleItemCertification(RefreshOrder: Record RefreshOrder; ItemNo: Code[20])
    var
        PotencyRec: Record MaterialPotencyRecord;
        Protocol: Record HandlingProtocol;
        DangerClass: Enum DangerousMaterialClass;
    begin
        // Find the potency record for this item to read the danger classification
        PotencyRec.SetRange(ItemNo, ItemNo);
        if not PotencyRec.FindFirst() then
            exit;

        DangerClass := PotencyRec.PTEDangerousMaterialClass;

        // Inert and MildlyUnstable do not require specialist certification
        if DangerClass in [DangerClass::Inert, DangerClass::MildlyUnstable] then
            exit;

        // Look up the handling protocol for this danger class
        if not Protocol.GetProtocolForClass(DangerClass, Protocol) then
            Error(NoProtocolDefinedErr, DangerClass, ItemNo);

        // If the protocol specifies a required certification, verify the enchanter holds it
        if Protocol.SpecialistCertificationRequired = '' then
            exit;

        if not EnchanterHoldsCertification(RefreshOrder.AssignedResource, Protocol.SpecialistCertificationRequired) then
            Error(EnchanterLacksCertificationErr,
                RefreshOrder.AssignedResource,
                Protocol.SpecialistCertificationRequired,
                ItemNo,
                DangerClass,
                RefreshOrder.No);
    end;

    /// Returns true if the given resource holds the specified certification.
    ///
    /// This implementation raises the OnCheckEnchanterCertification integration event,
    /// allowing NimbusCore GuildCertification to supply real certification data.
    /// If no subscriber handles the event, the method returns false (fail-safe / deny by default).
    procedure EnchanterHoldsCertification(ResourceNo: Code[20]; CertificationCode: Code[20]): Boolean
    var
        HazardousEvents: Codeunit HazardousIntegrationEvents;
        IsHandled: Boolean;
        HoldsCert: Boolean;
    begin
        HoldsCert := false;
        HazardousEvents.OnCheckEnchanterCertification(ResourceNo, CertificationCode, HoldsCert, IsHandled);
        if IsHandled then
            exit(HoldsCert);

        // Conservative default: deny certification if NimbusCore does not confirm.
        // Override via OnCheckEnchanterCertification subscriber in NimbusCore or the PTE test app.
        exit(false);
    end;
}
