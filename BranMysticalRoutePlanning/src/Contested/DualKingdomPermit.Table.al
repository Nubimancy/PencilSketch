namespace Nubimancy.MysticalRoute.Contested;

using Nubimancy.Supply.Route;

/// <summary>
/// Records permits issued for crossing contested territory between two kingdoms.
/// Permit issuance is governed by the operating hero's diplomatic status
/// (read from NimbusCoreFoundation HeroDiplomaticStatus).
/// </summary>
table 50020 DualKingdomPermit
{
    Caption = 'Dual Kingdom Permit';
    DataClassification = CustomerContent;
    LookupPageId = DualKingdomPermitList;
    DrillDownPageId = DualKingdomPermitList;

    fields
    {
        field(1; PermitNo; Code[20])
        {
            Caption = 'Permit No.';
            ToolTip = 'Specifies the unique permit number.';
            DataClassification = CustomerContent;
            NotBlank = true;
        }
        field(2; RouteCode; Code[20])
        {
            Caption = 'Route Code';
            ToolTip = 'Specifies the route this permit applies to.';
            DataClassification = CustomerContent;
            TableRelation = "Route Header".Code;
        }
        field(10; KingdomACode; Code[10])
        {
            Caption = 'Kingdom A Code';
            ToolTip = 'Specifies the first kingdom involved in the contested route crossing.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(11; KingdomBCode; Code[10])
        {
            Caption = 'Kingdom B Code';
            ToolTip = 'Specifies the second kingdom involved in the contested route crossing.';
            DataClassification = CustomerContent;
            TableRelation = "Country/Region".Code;
        }
        field(20; ContestedRouteType; Enum ContestedRouteType)
        {
            Caption = 'Contested Route Type';
            ToolTip = 'Specifies the classification of the contested territory.';
            DataClassification = CustomerContent;
        }
        field(30; IssueDate; Date)
        {
            Caption = 'Issue Date';
            ToolTip = 'Specifies the date this permit was issued.';
            DataClassification = CustomerContent;
        }
        field(31; ExpiryDate; Date)
        {
            Caption = 'Expiry Date';
            ToolTip = 'Specifies the date on which this permit expires.';
            DataClassification = CustomerContent;
        }
        field(40; IssuingAuthority; Text[100])
        {
            Caption = 'Issuing Authority';
            ToolTip = 'Specifies the authority or office that issued this permit.';
            DataClassification = CustomerContent;
        }
        field(50; Status; Enum DualKingdomPermitStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current status of this permit.';
            DataClassification = CustomerContent;
            InitValue = Active;
        }
        field(60; DiplomaticStatusRequired; Text[50])
        {
            Caption = 'Diplomatic Status Required';
            ToolTip = 'Specifies the minimum diplomatic status code required to use this permit.';
            DataClassification = CustomerContent;
        }
        field(70; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any conditions or notes for this permit.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; PermitNo)
        {
            Clustered = true;
        }
        key(RouteKey; RouteCode)
        {
        }
        key(StatusKey; Status, ExpiryDate)
        {
        }
        key(KingdomsKey; KingdomACode, KingdomBCode)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; PermitNo, RouteCode, KingdomACode, KingdomBCode, Status, ExpiryDate)
        {
        }
    }
}
