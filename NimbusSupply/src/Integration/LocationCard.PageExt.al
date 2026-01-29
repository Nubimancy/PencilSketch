namespace Nubimancy.Supply.Integration;

using Nubimancy.Supply.Route;
using Nubimancy.Supply.Setup;

pageextension 81060 "Location Card Supply Ext" extends "Location Card"
{
    layout
    {
        addlast(content)
        {
            group("Supply Chain")
            {
                Caption = 'Supply Chain';

                field("Location Type"; Rec."Location Type")
                {
                    ApplicationArea = All;
                    Caption = 'Location Type';
                    ToolTip = 'Specifies the type of location in the supply chain (Distribution Center, Regional Hub, etc.).';
                }
                field("Geographic Challenge Ref"; Rec."Geographic Challenge Ref")
                {
                    ApplicationArea = All;
                    Caption = 'Geographic Challenge Ref';
                    ToolTip = 'Specifies the geographic challenge or route difficulty reference for accessing this location.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    Caption = 'Capacity';
                    ToolTip = 'Specifies the storage or handling capacity for this location.';
                }
            }
        }
    }
}
