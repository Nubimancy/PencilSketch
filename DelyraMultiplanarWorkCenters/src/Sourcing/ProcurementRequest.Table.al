namespace Nubimancy.MultiPlanar.Sourcing;

table 59010 ProcurementRequest
{
    Caption = 'Procurement Request';
    DataClassification = CustomerContent;
    LookupPageId = ProcurementRequestCard;
    DrillDownPageId = ProcurementRequestCard;

    fields
    {
        field(1; RequestNo; Code[20])
        {
            Caption = 'Request No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique request number for this material sourcing request.';
        }
        field(10; MaterialType; Text[100])
        {
            Caption = 'Material Type';
            NotBlank = true;
            ToolTip = 'Specifies the type of exotic material being sourced (e.g., Dream Crystal, Volcanic Ore, Moonpetal Extract).';
        }
        field(11; MaterialItemNo; Code[20])
        {
            Caption = 'Material Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the BC Item linked to this material type, if one exists in inventory.';
        }
        field(20; QuantityRequired; Decimal)
        {
            Caption = 'Quantity Required';
            MinValue = 0;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the material required to fulfil the sourcing need.';
        }
        field(21; UnitOfMeasure; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure".Code;
            ToolTip = 'Specifies the unit of measure for the required quantity.';
        }
        field(30; TargetRealm; Text[100])
        {
            Caption = 'Target Realm';
            ToolTip = 'Specifies the preferred realm or region to source from (e.g., Ashford for volcanic materials, Starhollow for dream crystals).';
        }
        field(31; TargetRealmCode; Code[20])
        {
            Caption = 'Target Realm Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the BC Country/Region code for the target sourcing realm.';
        }
        field(40; CandidateVendorNo; Code[20])
        {
            Caption = 'Candidate Vendor No.';
            TableRelation = RareMaterialVendor.VendorNo;
            ToolTip = 'Specifies the rare material vendor identified as a candidate for this request.';

            trigger OnValidate()
            var
                Vendor: Record RareMaterialVendor;
            begin
                if Rec.CandidateVendorNo <> '' then begin
                    Vendor.Get(Rec.CandidateVendorNo);
                    if Vendor.Status = VendorStatus::Rejected then
                        Error(RejectedVendorErr, Rec.CandidateVendorNo);
                    // Auto-advance status once a vendor is identified
                    if Rec.Status = ProcurementRequestStatus::Submitted then
                        Rec.Status := ProcurementRequestStatus::VendorIdentified;
                end;
            end;
        }
        field(50; Status; Enum ProcurementRequestStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this procurement request.';
        }
        field(60; RequesterUserID; Code[50])
        {
            Caption = 'Requester';
            ToolTip = 'Specifies the user ID of the person who raised this procurement request.';
        }
        field(61; RequestDate; Date)
        {
            Caption = 'Request Date';
            ToolTip = 'Specifies the date this request was created.';
        }
        field(62; RequiredByDate; Date)
        {
            Caption = 'Required By Date';
            ToolTip = 'Specifies the date by which the material is needed for production.';
        }
        field(70; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this procurement request, such as quality requirements or dimensional stability preferences.';
        }
    }

    keys
    {
        key(PK; RequestNo)
        {
            Clustered = true;
        }
        key(ByStatus; Status, RequestDate)
        {
        }
        key(ByVendor; CandidateVendorNo, Status)
        {
        }
        key(ByRealm; TargetRealmCode, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RequestNo, MaterialType, Status, RequestDate)
        {
        }
    }

    trigger OnInsert()
    begin
        if Rec.RequestDate = 0D then
            Rec.RequestDate := Today();
        if Rec.RequesterUserID = '' then
            Rec.RequesterUserID := CopyStr(UserId(), 1, 50);
    end;

    var
        RejectedVendorErr: Label 'Vendor %1 has been rejected and cannot be assigned to a procurement request. Choose a Prospect, Under Evaluation, or Approved vendor.', Comment = '%1 = Vendor No.';
}
