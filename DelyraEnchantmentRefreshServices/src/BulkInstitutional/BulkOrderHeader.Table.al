namespace Nubimancy.EnchantRefresh.BulkInstitutional;

table 60017 BulkOrderHeader
{
    Caption = 'Bulk Order Header';
    DataClassification = CustomerContent;
    DrillDownPageId = BulkOrderCard;
    LookupPageId = BulkOrderList;

    fields
    {
        field(1; OrderNo; Code[20])
        {
            Caption = 'Order No.';
            ToolTip = 'Specifies the unique number for this bulk enchantment order.';
        }
        field(2; InstitutionalAccountNo; Code[20])
        {
            Caption = 'Institutional Account No.';
            DataClassification = CustomerContent;
            TableRelation = InstitutionalAccount.AccountNo;
            ToolTip = 'Specifies the institutional account that placed this bulk order.';

            trigger OnValidate()
            var
                Account: Record InstitutionalAccount;
            begin
                if Rec.InstitutionalAccountNo = '' then begin
                    Rec.AccountName := '';
                    exit;
                end;
                Account.Get(Rec.InstitutionalAccountNo);
                Rec.AccountName := Account.AccountName;
                Rec.AssignedPricingTier := Account.AssignedPricingTier;
            end;
        }
        field(3; AccountName; Text[100])
        {
            Caption = 'Account Name';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the institutional account.';
        }
        field(10; ContractStart; Date)
        {
            Caption = 'Contract Start';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the start date of the bulk order contract period.';
        }
        field(11; ContractEnd; Date)
        {
            Caption = 'Contract End';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the end date of the bulk order contract period.';

            trigger OnValidate()
            begin
                if (Rec.ContractEnd <> 0D) and (Rec.ContractStart <> 0D) and (Rec.ContractEnd < Rec.ContractStart) then
                    Error('Contract End date cannot be before Contract Start date.');
            end;
        }
        field(20; TotalOrderValue; Decimal)
        {
            Caption = 'Total Order Value';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
            ToolTip = 'Specifies the total committed value of this bulk order, calculated from all lines.';
        }
        field(21; AssignedPricingTier; Code[20])
        {
            Caption = 'Assigned Pricing Tier';
            DataClassification = CustomerContent;
            TableRelation = VolumePricingTier.TierCode;
            ToolTip = 'Specifies the volume pricing tier applied to this bulk order.';
        }
        field(30; Status; Enum BulkOrderStatus)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current status of this bulk order.';
        }
        field(40; AccountManagerNo; Code[20])
        {
            Caption = 'Account Manager No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ToolTip = 'Specifies the resource responsible for managing this bulk order.';
        }
        field(50; Notes; Text[2048])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes or terms for this bulk order.';
        }
    }

    keys
    {
        key(PK; OrderNo)
        {
            Clustered = true;
        }
        key(AccountKey; InstitutionalAccountNo, Status)
        {
        }
        key(ContractKey; ContractStart, ContractEnd)
        {
        }
        key(StatusKey; Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; OrderNo, AccountName, Status, TotalOrderValue)
        {
        }
        fieldgroup(Brick; OrderNo, AccountName, Status, ContractEnd)
        {
        }
    }

    /// Confirms the bulk order, locking it from further line edits.
    procedure Confirm()
    begin
        Rec.TestField(InstitutionalAccountNo);
        Rec.TestField(ContractStart);
        Rec.TestField(ContractEnd);
        Rec.TestField(Status, Rec.Status::Draft);
        Rec.Status := Rec.Status::Confirmed;
        Rec.Modify(true);
    end;

    /// Recalculates TotalOrderValue from all BulkOrderLine records.
    procedure RecalculateTotalValue()
    var
        Line: Record BulkOrderLine;
    begin
        Line.SetRange(OrderNo, Rec.OrderNo);
        Line.CalcSums(LineValue);
        Rec.TotalOrderValue := Line.LineValue;
        Rec.Modify(true);
    end;
}
