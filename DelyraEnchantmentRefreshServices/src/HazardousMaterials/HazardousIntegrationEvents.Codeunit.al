namespace Nubimancy.EnchantRefresh.HazardousMaterials;

/// <summary>
/// Integration events for the HazardousMaterials module.
/// Subscribers can provide real certification data from NimbusCore GuildCertification
/// or any external credential store.
/// </summary>
codeunit 60024 HazardousIntegrationEvents
{
    /// <summary>
    /// Raised by MaterialCertificationChecker to verify whether an enchanter resource
    /// holds the required specialist certification for a dangerous material class.
    ///
    /// Subscribe to this event in NimbusCore or a test codeunit to supply real
    /// GuildCertification data. Set IsHandled = true and HoldsCertification to the
    /// verification result to override the default deny-all behaviour.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCheckEnchanterCertification(ResourceNo: Code[20]; CertificationCode: Code[20]; var HoldsCertification: Boolean; var IsHandled: Boolean)
    begin
    end;

    /// <summary>
    /// Raised after a dangerous material is flagged on a refresh order.
    /// Use this event to trigger safety alerts, log hazardous material usage,
    /// or notify workshop safety officers.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnAfterDangerousMaterialDetected(RefreshOrderNo: Code[20]; ItemNo: Code[20]; DangerClass: Enum DangerousMaterialClass; ProtocolCode: Code[20])
    begin
    end;

    /// <summary>
    /// Raised when a certification check blocks order confirmation.
    /// Use this event to log failed certification checks or notify administrators.
    /// </summary>
    [IntegrationEvent(false, false)]
    procedure OnCertificationCheckBlocked(RefreshOrderNo: Code[20]; ResourceNo: Code[20]; RequiredCertificationCode: Code[20]; DangerClass: Enum DangerousMaterialClass)
    begin
    end;
}
