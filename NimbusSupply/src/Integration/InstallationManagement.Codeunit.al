namespace Nubimancy.Supply.Integration;

using Nubimancy.Supply.Setup;

/// <summary>
/// Handles installation logic for the Nimbus Supply extension.
/// </summary>
codeunit 81060 "Installation Management"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        SupplySetup: Record SupplySetup;
    begin
        if not SupplySetup.Get() then begin
            SupplySetup.Init();
            SupplySetup.Insert(true);
        end;
    end;
}
