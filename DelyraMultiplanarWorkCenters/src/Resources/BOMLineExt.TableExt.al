namespace Nubimancy.MultiPlanar.Resources;

using Microsoft.Manufacturing.ProductionBOM;
using Nubimancy.MultiPlanar.Foundation;

tableextension 59003 "BOM Line Ext." extends "Production BOM Line"
{
    fields
    {
        field(59000; "Dimensional Transit Required"; Boolean)
        {
            Caption = 'Dimensional Transit Required';
            ToolTip = 'Specifies whether this component requires dimensional transit to the pocket dimension workshop.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(59001; "Material Stability Override"; Enum "Stability Rating")
        {
            Caption = 'Material Stability Override';
            ToolTip = 'Specifies an override stability rating for this component in dimensional context.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }
}
