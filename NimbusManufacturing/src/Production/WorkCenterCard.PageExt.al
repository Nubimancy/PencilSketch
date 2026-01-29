namespace Nubimancy.Manufacturing.Production;

pageextension 83021 "Nubimancy Work Center Card" extends "Work Center Card"
{
    layout
    {
        addafter(General)
        {
            group("Nubimancy Details")
            {
                Caption = 'Nubimancy Details';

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
                field("Multi Location Support"; Rec."Multi Location Support")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether this work center supports operations across multiple locations.';
                }
                field("Maintenance Schedule"; Rec."Maintenance Schedule")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maintenance schedule for this work center.';
                }
                field("Next Maintenance Date"; Rec."Next Maintenance Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the next scheduled maintenance date for this work center.';
                }
            }
        }
    }
}
