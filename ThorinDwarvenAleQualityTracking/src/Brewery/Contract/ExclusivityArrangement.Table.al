namespace Nubimancy.AleQuality.Brewery;

using Nubimancy.AleQuality.AleType;

table 62022 ExclusivityArrangement
{
    Caption = 'Exclusivity Arrangement';
    DataClassification = CustomerContent;
    DrillDownPageId = ExclusivityArrangementSubpage;
    LookupPageId = ExclusivityArrangementSubpage;

    fields
    {
        field(1; ArrangementNo; Code[20])
        {
            Caption = 'Arrangement No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this exclusivity arrangement.';
        }
        field(2; ContractNo; Code[20])
        {
            Caption = 'Contract No.';
            DataClassification = CustomerContent;
            TableRelation = BrewerySourcingContract.ContractNo;
            ToolTip = 'Specifies the brewery sourcing contract this exclusivity arrangement belongs to.';

            trigger OnValidate()
            begin
                if Rec.ContractNo <> '' then begin
                    BrewerySourcingContractRec.Get(Rec.ContractNo);
                    Rec.BreweryVendorNo := BrewerySourcingContractRec.BreweryVendorNo;
                end;
            end;
        }
        field(3; BreweryVendorNo; Code[20])
        {
            Caption = 'Brewery Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor."No.";
            Editable = false;
            ToolTip = 'Specifies the brewery vendor covered by this exclusivity arrangement. Populated automatically from the linked contract.';
        }
        field(10; ExclusivityType; Enum ExclusivityType)
        {
            Caption = 'Exclusivity Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this is a Full, Regional, or Category exclusivity arrangement.';
        }
        field(11; Territory; Text[100])
        {
            Caption = 'Territory';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the geographic territory covered by this exclusivity arrangement. Leave blank for full-realm arrangements.';
        }
        field(12; AleCategory; Enum AleCategory)
        {
            Caption = 'Ale Category';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the ale category restricted by this exclusivity arrangement.';
        }
        field(20; EffectiveDate; Date)
        {
            Caption = 'Effective Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which this exclusivity arrangement becomes active.';
        }
        field(21; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date on which this exclusivity arrangement expires.';

            trigger OnValidate()
            begin
                if (Rec.ExpiryDate <> 0D) and (Rec.EffectiveDate <> 0D) then
                    if Rec.ExpiryDate < Rec.EffectiveDate then
                        Error(ExpiryBeforeEffectiveErr, Rec.ExpiryDate, Rec.EffectiveDate);
            end;
        }
        field(30; CompetingVendorRestriction; Text[250])
        {
            Caption = 'Competing Vendor Restriction';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any named competing vendors or vendor categories that are prohibited from sourcing the same ale category in the defined territory during the arrangement period.';
        }
        field(40; Status; Enum BrewerySourcingContractStatus)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current status of this exclusivity arrangement.';
        }
        field(50; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes or enforcement details for this exclusivity arrangement.';
        }
    }

    keys
    {
        key(PK; ArrangementNo)
        {
            Clustered = true;
        }
        key(ContractKey; ContractNo, AleCategory, ExclusivityType)
        {
        }
        key(VendorCategoryKey; BreweryVendorNo, AleCategory, EffectiveDate)
        {
        }
        key(DateKey; EffectiveDate, ExpiryDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ArrangementNo, ExclusivityType, AleCategory, Territory, Status)
        {
        }
        fieldgroup(Brick; ArrangementNo, ExclusivityType, AleCategory, ExpiryDate)
        {
        }
    }

    var
        BrewerySourcingContractRec: Record BrewerySourcingContract;
        ExpiryBeforeEffectiveErr: Label 'Expiry Date %1 must not be before Effective Date %2.', Comment = '%1=Expiry Date, %2=Effective Date';
}
