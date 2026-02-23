namespace Nubimancy.TavernNetwork.LimitedEdition;

table 63008 LimitedEditionAllocation
{
    Caption = 'Limited Edition Allocation';
    DataClassification = CustomerContent;
    DrillDownPageId = LimitedEditionAllocationCard;
    LookupPageId = LimitedEditionAllocationCard;

    fields
    {
        field(1; AllocationNo.; Code[20])
        {
            Caption = 'Allocation No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this limited edition allocation.';
        }
        field(2; AleTypeCode; Code[20])
        {
            Caption = 'Ale Type Code';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the limited edition ale item this allocation covers.';
        }
        field(3; AleDescription; Text[100])
        {
            Caption = 'Ale Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field(AleTypeCode)));
            Editable = false;
            ToolTip = 'Specifies the description of the limited edition ale (calculated from the Item table).';
        }
        field(10; TotalUnits; Integer)
        {
            Caption = 'Total Units';
            MinValue = 0;
            ToolTip = 'Specifies the total number of units available in this limited edition run.';

            trigger OnValidate()
            begin
                ValidateUnitsConsistency();
                RemainingUnits := TotalUnits - AllocatedUnits;
            end;
        }
        field(11; AllocatedUnits; Integer)
        {
            Caption = 'Allocated Units';
            MinValue = 0;
            Editable = false;
            ToolTip = 'Specifies the number of units that have been allocated to customers or waitlist entries.';

            trigger OnValidate()
            begin
                RemainingUnits := TotalUnits - AllocatedUnits;
            end;
        }
        field(12; RemainingUnits; Integer)
        {
            Caption = 'Remaining Units';
            Editable = false;
            ToolTip = 'Specifies the number of unallocated units still available (Total Units minus Allocated Units). Updated automatically when units change.';
        }
        field(20; ReleaseDate; Date)
        {
            Caption = 'Release Date';
            ToolTip = 'Specifies the date this limited edition ale is available for distribution.';
        }
        field(21; AllocationDeadline; Date)
        {
            Caption = 'Allocation Deadline';
            ToolTip = 'Specifies the date after which unallocated units are released back to general distribution.';
        }
        field(22; Status; Enum AllocationStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this allocation (Planned, Open, Fully Allocated, Released, or Closed).';
        }
        field(30; BreweryVendorNo.; Code[20])
        {
            Caption = 'Brewery Vendor No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the brewery vendor that produced this limited edition ale.';
        }
        field(31; Description; Text[250])
        {
            Caption = 'Description';
            ToolTip = 'Specifies any additional information about this limited edition release.';
        }
    }

    keys
    {
        key(PK; AllocationNo.)
        {
            Clustered = true;
        }
        key(AleStatus; AleTypeCode, Status)
        {
        }
        key(ReleaseDate; ReleaseDate, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AllocationNo., AleTypeCode, TotalUnits, AllocatedUnits, Status, ReleaseDate)
        {
        }
    }

    local procedure ValidateUnitsConsistency()
    begin
        if TotalUnits < AllocatedUnits then
            Error(TotalUnitsErr, AllocationNo., AllocatedUnits);
    end;

    var
        TotalUnitsErr: Label 'Total Units for allocation %1 cannot be less than the already Allocated Units (%2).', Comment = '%1 = Allocation No., %2 = Allocated Units';
}
