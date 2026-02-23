namespace Nubimancy.EnchantRefresh.BulkInstitutional;

table 60016 InstitutionalAccount
{
    Caption = 'Institutional Account';
    DataClassification = CustomerContent;
    DrillDownPageId = InstitutionalAccountCard;
    LookupPageId = InstitutionalAccountList;

    fields
    {
        field(1; AccountNo; Code[20])
        {
            Caption = 'Account No.';
            ToolTip = 'Specifies the unique account number for this institutional client.';
        }
        field(2; AccountName; Text[100])
        {
            Caption = 'Account Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the institution or organisation.';
        }
        field(3; AccountType; Enum InstitutionalAccountType)
        {
            Caption = 'Account Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the type of institution (e.g., Government Body, Mages Guild, Academy).';
        }
        field(10; ContactNo; Code[20])
        {
            Caption = 'Contact No.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
            ToolTip = 'Specifies the primary contact person for this institutional account.';
        }
        field(11; CustomerNo; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
            ToolTip = 'Specifies the linked customer record for billing purposes.';
        }
        field(20; AssignedPricingTier; Code[20])
        {
            Caption = 'Assigned Pricing Tier';
            DataClassification = CustomerContent;
            TableRelation = VolumePricingTier.TierCode;
            ToolTip = 'Specifies the volume pricing tier assigned to this account.';
        }
        field(21; CreditLimit; Decimal)
        {
            Caption = 'Credit Limit';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the maximum outstanding order value allowed for this account.';
        }
        field(30; Status; Enum InstitutionalAccountStatus)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current status of this institutional account.';
        }
        field(40; AccountOpenedDate; Date)
        {
            Caption = 'Account Opened Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date this institutional account was opened.';
        }
        field(41; LastOrderDate; Date)
        {
            Caption = 'Last Order Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the most recent bulk order placed by this account.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes about this institutional account.';
        }
    }

    keys
    {
        key(PK; AccountNo)
        {
            Clustered = true;
        }
        key(TypeKey; AccountType, Status)
        {
        }
        key(CustomerKey; CustomerNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; AccountNo, AccountName, AccountType, Status)
        {
        }
        fieldgroup(Brick; AccountNo, AccountName, AccountType, AssignedPricingTier)
        {
        }
    }
}
