namespace Nubimancy.Exhibition.CRM;

using Nubimancy.Exhibition.Setup;

codeunit 82061 "Installation Management"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        ExhibitionSetup: Record ExhibitionSetup;
    begin
        if not ExhibitionSetup.Get() then begin
            ExhibitionSetup.Init();
            ExhibitionSetup.Insert(true);
        end;
    end;
}
