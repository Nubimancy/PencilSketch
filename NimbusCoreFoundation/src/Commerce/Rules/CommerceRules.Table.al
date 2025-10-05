namespace Nimbus.CoreFoundation.Commerce.Rules;

using Nimbus.CoreFoundation.Cities.Management;

/// <summary>
/// Commerce Rules - defines cultural commerce regulations for cities
/// </summary>
table 80030 CommerceRules
{
    Caption = 'Commerce Rules';
    DataClassification = CustomerContent;
    LookupPageId = CommerceRulesList;
    DrillDownPageId = CommerceRulesList;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Commerce Rules Code';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(10; ApplicableCityCode; Code[20])
        {
            Caption = 'Applicable City Code';
            DataClassification = CustomerContent;
            TableRelation = City;
        }
        field(11; CulturalAffinity; Enum CulturalAffinity)
        {
            Caption = 'Cultural Affinity';
            DataClassification = CustomerContent;
        }
        field(20; RequiresMerchantLicense; Boolean)
        {
            Caption = 'Requires Merchant License';
            DataClassification = CustomerContent;
        }
        field(21; RequiresCustomsInspection; Boolean)
        {
            Caption = 'Requires Customs Inspection';
            DataClassification = CustomerContent;
        }
        field(22; RequiresCulturalApproval; Boolean)
        {
            Caption = 'Requires Cultural Approval';
            DataClassification = CustomerContent;
        }
        field(30; DefaultTariffPercentage; Decimal)
        {
            Caption = 'Default Tariff Percentage';
            DataClassification = CustomerContent;
            MinValue = 0;
            DecimalPlaces = 0 : 2;
        }
        field(31; ProcessingFeeAmount; Decimal)
        {
            Caption = 'Processing Fee Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; MaxDailyTradeValue; Decimal)
        {
            Caption = 'Max Daily Trade Value';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(41; RequiresTradeValueApproval; Boolean)
        {
            Caption = 'Requires Trade Value Approval';
            DataClassification = CustomerContent;
        }
        field(50; BusinessHoursStart; Time)
        {
            Caption = 'Business Hours Start';
            DataClassification = CustomerContent;
        }
        field(51; BusinessHoursEnd; Time)
        {
            Caption = 'Business Hours End';
            DataClassification = CustomerContent;
        }
        field(52; RestrictedDays; Text[100])
        {
            Caption = 'Restricted Days';
            DataClassification = CustomerContent;
        }
        field(100; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = CustomerContent;
        }
        field(101; LastModifiedDateTime; DateTime)
        {
            Caption = 'Last Modified Date Time';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
        key(City; ApplicableCityCode)
        {
        }
        key(Culture; CulturalAffinity)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, ApplicableCityCode)
        {
        }
    }

    trigger OnInsert()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        LastModifiedDateTime := CurrentDateTime();
    end;

    trigger OnDelete()
    var
        TradeRestriction: Record TradeRestriction;
    begin
        TradeRestriction.SetRange(CommerceRulesCode, Code);
        TradeRestriction.DeleteAll(true);
    end;
}
