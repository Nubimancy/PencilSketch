namespace Nubimancy.CoreFoundation.UI;

using Nubimancy.CoreFoundation.Setup;

codeunit 80060 InstallationManagement
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        GeneralSetup: Record "General Setup";
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeInstallPerCompany(IsHandled);
        if IsHandled then
            exit;

        if not GeneralSetup.Get() then begin
            GeneralSetup.Init();
            GeneralSetup.Insert();
        end;

        IntEvents.OnAfterInstallPerCompany();
    end;

    trigger OnInstallAppPerDatabase()
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeInstallPerDatabase(IsHandled);
        if IsHandled then
            exit;

        // Database-level initialization if needed

        IntEvents.OnAfterInstallPerDatabase();
    end;
}
