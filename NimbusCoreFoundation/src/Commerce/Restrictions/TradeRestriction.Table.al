namespace Nimbus.CoreFoundation.Commerce.Restrictions;

using Nimbus.CoreFoundation.Commerce.Rules;

/// <summary>
/// Trade Restriction - specific restrictions within commerce rules
/// </summary>
table 80031 TradeRestriction
{
    Caption = 'Trade Restriction';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CommerceRulesCode; Code[20])
        {
            Caption = 'Commerce Rules Code';
            DataClassification = CustomerContent;
            TableRelation = CommerceRules;
            NotBlank = true;
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
            DataClassification = CustomerContent;
        }
        field(10; RestrictionType; Enum RestrictionType)
        {
            Caption = 'Restriction Type';
            DataClassification = CustomerContent;
        }
        field(11; RestrictionDescription; Text[250])
        {
            Caption = 'Restriction Description';
            DataClassification = CustomerContent;
        }
        field(20; ItemCategoryFilter; Text[100])
        {
            Caption = 'Item Category Filter';
            DataClassification = CustomerContent;
        }
        field(21; MagicalIntensityMin; Integer)
        {
            Caption = 'Min Magical Intensity';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(22; MagicalIntensityMax; Integer)
        {
            Caption = 'Max Magical Intensity';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(30; QuantityLimit; Decimal)
        {
            Caption = 'Quantity Limit';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(31; ValueLimit; Decimal)
        {
            Caption = 'Value Limit';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(40; SeasonStartDate; Date)
        {
            Caption = 'Season Start Date';
            DataClassification = CustomerContent;
        }
        field(41; SeasonEndDate; Date)
        {
            Caption = 'Season End Date';
            DataClassification = CustomerContent;
        }
        field(50; LicenseRequired; Code[20])
        {
            Caption = 'License Required';
            DataClassification = CustomerContent;
        }
        field(51; ApprovalAuthority; Text[100])
        {
            Caption = 'Approval Authority';
            DataClassification = CustomerContent;
        }
        field(60; PenaltyAmount; Decimal)
        {
            Caption = 'Penalty Amount';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(61; EnforcementLevel; Option)
        {
            Caption = 'Enforcement Level';
            DataClassification = CustomerContent;
            OptionMembers = Warning,Block,RequireApproval,AutoReport;
            OptionCaption = 'Warning,Block,Require Approval,Auto Report';
        }
        field(100; Active; Boolean)
        {
            Caption = 'Active';
            DataClassification = CustomerContent;
            InitValue = true;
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
        key(PK; CommerceRulesCode, LineNo)
        {
            Clustered = true;
        }
        key(Type; RestrictionType, Active)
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
}
