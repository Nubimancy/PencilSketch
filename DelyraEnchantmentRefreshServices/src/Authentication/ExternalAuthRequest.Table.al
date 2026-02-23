namespace Nubimancy.EnchantRefresh.Authentication;

table 60013 ExternalAuthRequest
{
    Caption = 'External Auth Request';
    DataClassification = CustomerContent;
    DrillDownPageId = ExternalAuthRequestCard;
    LookupPageId = ExternalAuthRequestList;

    fields
    {
        field(1; RequestNo; Code[20])
        {
            Caption = 'Request No.';
            ToolTip = 'Specifies the unique number for this authentication request.';
        }
        field(2; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the customer submitting the item for authentication.';

            trigger OnValidate()
            var
                Cust: Record Customer;
            begin
                if Rec.CustomerNo = '' then begin
                    Rec.CustomerName := '';
                    exit;
                end;
                Cust.Get(Rec.CustomerNo);
                Rec.CustomerName := Cust.Name;
            end;
        }
        field(3; CustomerName; Text[100])
        {
            Caption = 'Customer Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the submitting customer.';
        }
        field(10; ItemDescription; Text[250])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the description of the item submitted for authentication.';
        }
        field(11; SubmissionDate; Date)
        {
            Caption = 'Submission Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the item was submitted for authentication.';
        }
        field(12; AuthenticationScope; Text[100])
        {
            Caption = 'Authentication Scope';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the scope of authentication requested (e.g., Enchantment Verification, Origin Certification, Dimensional Stability).';
        }
        field(20; AssignedEnchanter; Code[20])
        {
            Caption = 'Assigned Enchanter';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the enchanter resource assigned to authenticate this item.';
        }
        field(30; Status; Enum AuthRequestStatus)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current status of this authentication request.';
        }
        field(40; PhysicalInspectionDate; Date)
        {
            Caption = 'Physical Inspection Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date scheduled for physical inspection of the item.';
        }
        field(41; PhysicalInspectionLocation; Code[10])
        {
            Caption = 'Physical Inspection Location';
            DataClassification = CustomerContent;
            TableRelation = Location.Code;
            ToolTip = 'Specifies the location where the physical inspection will take place.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes or observations for this authentication request.';
        }
        field(60; EstimatedFee; Decimal)
        {
            Caption = 'Estimated Fee';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the estimated fee for the authentication service.';
        }
    }

    keys
    {
        key(PK; RequestNo)
        {
            Clustered = true;
        }
        key(CustomerKey; CustomerNo, SubmissionDate)
        {
        }
        key(StatusKey; Status, SubmissionDate)
        {
        }
        key(EnchanterKey; AssignedEnchanter, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RequestNo, CustomerName, Status)
        {
        }
        fieldgroup(Brick; RequestNo, CustomerName, Status, SubmissionDate)
        {
        }
    }
}
