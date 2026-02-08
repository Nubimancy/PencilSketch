namespace Nubimancy.Supply.Integration;

using Nubimancy.Supply.Setup;

/// <summary>
/// Handles installation logic for the Nimbus Supply extension.
/// </summary>
codeunit 81060 InstallationManagement
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        SupplySetup: Record SupplySetup;
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeInstallPerCompany(IsHandled);
        if IsHandled then
            exit;

        if not SupplySetup.Get() then begin
            SupplySetup.Init();
            SupplySetup.Insert(true);
        end;

        IntEvents.OnAfterInstallPerCompany();
    end;
}
