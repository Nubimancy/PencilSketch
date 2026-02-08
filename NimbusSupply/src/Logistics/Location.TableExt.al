namespace Nubimancy.Supply.Logistics;

using Microsoft.Inventory.Location;
using Nubimancy.Supply.Route;

/// <summary>
/// Extends the Location table with supply chain and logistics capabilities.
/// </summary>
tableextension 81000 Location extends Location
{
    fields
    {
        field(81000; NIMLocationType; Enum LocationType)
        {
            Caption = 'Location Type';
            ToolTip = 'Specifies the type of location in the supply chain (Distribution Center, Regional Hub, etc.).';
            DataClassification = CustomerContent;
        }
        field(81001; NIMCapacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the storage or handling capacity for this location.';
            DataClassification = CustomerContent;
            MinValue = 0;

            trigger OnValidate()
            var
                CapacityNegativeErr: Label 'Capacity cannot be negative.';
                ErrorInfo: ErrorInfo;
            begin
                if Capacity < 0 then begin
                    ErrorInfo.Title := 'Invalid Capacity';
                    ErrorInfo.Message := CapacityNegativeErr;
                    ErrorInfo.AddAction('Edit Location', Codeunit::"Transfer Order Manager", 'EditLocation');
                    Error(ErrorInfo);
                end;
            end;
        }
        field(81002; NIMGeographicChallengeRef; Code[20])
        {
            Caption = 'Geographic Challenge Ref';
            ToolTip = 'Specifies the geographic challenge or route difficulty reference for accessing this location.';
            DataClassification = CustomerContent;
            TableRelation = RouteDifficulty;
        }
    }
}
