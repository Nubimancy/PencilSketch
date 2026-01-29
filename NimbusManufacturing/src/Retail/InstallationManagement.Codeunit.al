namespace Nubimancy.Manufacturing.Retail;

codeunit 83061 "Retail Installation Mgmt"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        RetailProfile: Record "Retail Location Profile";
    begin
        if RetailProfile.IsEmpty() then
            InitializeDefaultData();
    end;

    local procedure InitializeDefaultData()
    begin
        // Default data initialization placeholder for retail location profiles.
        // Extend this procedure to seed default profiles for workshop and retail operations.
    end;
}
