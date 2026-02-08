namespace Nubimancy.Supply.Warehouse;

using Microsoft.Inventory.Location;

table 81030 WarehouseZone
{
    Caption = 'Warehouse Zone';
    DataClassification = CustomerContent;
    DataCaptionFields = Code, "Location Code", Description;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the unique code for the warehouse zone.';
            DataClassification = CustomerContent;
        }
        field(2; LocationCode; Code[10])
        {
            Caption = 'Location Code';
            ToolTip = 'Specifies the location code where this warehouse zone is located.';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies a description of the warehouse zone.';
            DataClassification = CustomerContent;
        }
        field(20; ZoneType; Option)
        {
            Caption = 'Zone Type';
            ToolTip = 'Specifies the type of warehouse zone (e.g., Receiving, Storage, Picking, Shipping, Climate Controlled).';
            DataClassification = CustomerContent;
            OptionMembers = " ",Receiving,Storage,Picking,Shipping,ClimateControlled;
            OptionCaption = ' ,Receiving,Storage,Picking,Shipping,Climate Controlled';
        }
        field(30; Capacity; Integer)
        {
            Caption = 'Capacity';
            ToolTip = 'Specifies the maximum capacity of the warehouse zone.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; CurrentUtilization; Decimal)
        {
            Caption = 'Current Utilization';
            ToolTip = 'Specifies the current utilization level of the warehouse zone.';
            DataClassification = CustomerContent;
        }
        field(40; TemperatureControlled; Boolean)
        {
            Caption = 'Temperature Controlled';
            ToolTip = 'Specifies if the warehouse zone is temperature controlled.';
            DataClassification = CustomerContent;
        }
        field(50; SharedFacility; Boolean)
        {
            Caption = 'Shared Facility';
            ToolTip = 'Specifies if this warehouse zone is part of a shared facility (e.g., Bran-Thorin shared warehouses).';
            DataClassification = CustomerContent;
        }
        field(51; CostAllocationPct; Decimal)
        {
            Caption = 'Cost Allocation %';
            ToolTip = 'Specifies the cost allocation percentage for shared facilities.';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
        }
    }

    keys
    {
        key(PK; Code, "Location Code")
        {
            Clustered = true;
        }
        key(LocationZoneType; "Location Code", "Zone Type")
        {
        }
        key(ByLocation; "Location Code")
        {
            SumIndexFields = "Capacity", "Current Utilization", "Cost Allocation Pct";
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, "Location Code", Description)
        {
        }
    }
}
