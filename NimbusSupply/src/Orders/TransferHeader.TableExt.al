namespace Nubimancy.Supply.Orders;

using Nubimancy.Supply.Route;
using Nubimancy.Supply.Setup;

/// <summary>
/// Extends Transfer Header with route and delivery tracking capabilities.
/// </summary>
tableextension 81020 "Transfer Header" extends "Transfer Header"
{
    fields
    {
        field(81010; "Route Code"; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route code for this transfer order, defining the path between locations.';
            DataClassification = CustomerContent;
            TableRelation = "Route Header".Code;
        }
        field(81011; "Estimated Delivery Date"; Date)
        {
            Caption = 'Estimated Delivery Date';
            ToolTip = 'Specifies the estimated delivery date based on route transit time and difficulty.';
            DataClassification = CustomerContent;
        }
        field(81012; "Difficulty Rating"; Enum RouteDifficultyLevel)
        {
            Caption = 'Difficulty Rating';
            ToolTip = 'Specifies the difficulty rating of the assigned route.';
            DataClassification = CustomerContent;
        }
        field(81013; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            ToolTip = 'Specifies the shipment number created from this transfer order.';
            DataClassification = CustomerContent;
        }
    }
}
