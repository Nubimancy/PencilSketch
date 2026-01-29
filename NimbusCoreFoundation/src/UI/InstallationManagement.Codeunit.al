namespace Nubimancy.CoreFoundation.UI;

using Nubimancy.CoreFoundation.Setup;

codeunit 80060 "Installation Management"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        GeneralSetup: Record "General Setup";
    begin
        if not GeneralSetup.Get() then begin
            GeneralSetup.Init();
            GeneralSetup.Insert();
        end;
    end;

    trigger OnInstallAppPerDatabase()
    begin
        // Database-level initialization if needed
    end;
}
