namespace Nimbus.Manufacturing.Extensions;

using Microsoft.Manufacturing.Routing;

tableextension 83002 NIMRoutingHeaderExt extends "Routing Header"
{
    fields
    {
        field(83000; NIMMagicalEnergyConsumption; Decimal)
        {
            Caption = 'Magical Energy Consumption';
            DataClassification = CustomerContent;
        }
        field(83001; NIMOptimalCastingTimeStart; Time)
        {
            Caption = 'Optimal Casting Time Start';
            DataClassification = CustomerContent;
        }
        field(83002; NIMOptimalCastingTimeEnd; Time)
        {
            Caption = 'Optimal Casting Time End';
            DataClassification = CustomerContent;
        }
        field(83003; NIMEnvironmentalRequirements; Text[250])
        {
            Caption = 'Environmental Requirements';
            DataClassification = CustomerContent;
        }
        field(83004; NIMRequiresMasterCrafter; Boolean)
        {
            Caption = 'Requires Master Crafter';
            DataClassification = CustomerContent;
        }
    }
}
