namespace Nubimancy.Manufacturing.Production;

pageextension 83020 "Nubimancy Work Center List" extends "Work Center List"
{
    layout
    {
        addafter(Name)
        {
            field("Work Center Status"; Rec."Work Center Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the current operational status of the work center (Operational, Maintenance, Offline).';
            }
            field("Capability Tags"; Rec."Capability Tags")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the capability tags for this work center, defining what operations it can perform.';
            }
        }
    }
}
