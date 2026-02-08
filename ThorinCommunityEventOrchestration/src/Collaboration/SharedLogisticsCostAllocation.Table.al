namespace Nubimancy.CommunityEvent.Collaboration;

using Nubimancy.CommunityEvent.Collaboration;

table 64011 SharedLogisticsCostAllocation
{
    Caption = 'Shared Logistics Cost Allocation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; ConvoyNo.; Code[20])
        {
            Caption = 'Convoy No.';
            ToolTip = 'Specifies the convoy this allocation applies to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "Shared Convoy Schedule"."Convoy No.";
        }
        field(3; AllocationType; Option)
        {
            Caption = 'Allocation Type';
            ToolTip = 'Specifies the type of cost allocation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Transport","Warehouse","Security","Insurance","Administrative";
            OptionCaption = ' ,Transport,Warehouse,Security,Insurance,Administrative';
        }
        field(10; TotalCost; Decimal)
        {
            Caption = 'Total Cost';
            ToolTip = 'Specifies the total cost to be allocated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(11; AllocationMethod; Option)
        {
            Caption = 'Allocation Method';
            ToolTip = 'Specifies the method used for cost allocation.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            OptionMembers = " ","Weight-Based","Volume-Based","Distance-Based","Equal Split","Custom";
            OptionCaption = ' ,Weight-Based,Volume-Based,Distance-Based,Equal Split,Custom';
        }
        field(20; ThorinAllocation%; Decimal)
        {
            Caption = 'Thorin Allocation %';
            ToolTip = 'Specifies the percentage allocated to Thorin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(21; ThorinAllocationAmount; Decimal)
        {
            Caption = 'Thorin Allocation Amount';
            ToolTip = 'Specifies the amount allocated to Thorin.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(22; BranAllocation%; Decimal)
        {
            Caption = 'Bran Allocation %';
            ToolTip = 'Specifies the percentage allocated to Bran.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            MaxValue = 100;
        }
        field(23; BranAllocationAmount; Decimal)
        {
            Caption = 'Bran Allocation Amount';
            ToolTip = 'Specifies the amount allocated to Bran.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
        }
        field(30; AllocationDate; Date)
        {
            Caption = 'Allocation Date';
            ToolTip = 'Specifies the date when the allocation was calculated.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(31; PostedtoG/L; Boolean)
        {
            Caption = 'Posted to G/L';
            ToolTip = 'Specifies if this allocation has been posted to the general ledger.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(32; G/LEntryNo.; Integer)
        {
            Caption = 'G/L Entry No.';
            ToolTip = 'Specifies the G/L entry number if posted.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Convoy; "Convoy No.", "Allocation Type")
        {
        }
    }
}
