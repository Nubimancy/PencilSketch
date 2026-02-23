namespace Nubimancy.TavernNetwork.TavernTapManagement;

using Nubimancy.TavernNetwork.TavernProfile;

table 63010 TavernTapConfiguration
{
    Caption = 'Tavern Tap Configuration';
    DataClassification = CustomerContent;
    DrillDownPageId = TavernTapConfigurationCard;
    LookupPageId = TavernTapConfigurationCard;

    fields
    {
        field(1; ConfigurationNo.; Code[20])
        {
            Caption = 'Configuration No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this tap configuration.';
        }
        field(2; TavernNo.; Code[20])
        {
            Caption = 'Tavern No.';
            TableRelation = Customer."No." where("Is Tavern" = const(true));
            ToolTip = 'Specifies the tavern customer this tap configuration applies to.';
        }
        field(3; TavernName; Text[100])
        {
            Caption = 'Tavern Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field(TavernNo.)));
            Editable = false;
            ToolTip = 'Specifies the name of the tavern (calculated from the Customer table).';
        }
        field(10; NumberOfTaps; Integer)
        {
            Caption = 'Number of Taps';
            MinValue = 1;
            ToolTip = 'Specifies the total number of ale taps installed at this tavern.';
        }
        field(11; ConfiguredDate; Date)
        {
            Caption = 'Configured Date';
            ToolTip = 'Specifies the date this tap configuration was recorded or last reviewed.';
        }
        field(12; ConfiguredBy; Code[50])
        {
            Caption = 'Configured By';
            TableRelation = User."User Name";
            ToolTip = 'Specifies the user who recorded or last updated this tap configuration.';
        }
        field(20; Notes; Text[250])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies any notes about the tap setup or equipment used at this tavern.';
        }
    }

    keys
    {
        key(PK; ConfigurationNo.)
        {
            Clustered = true;
        }
        key(TavernDate; TavernNo., ConfiguredDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ConfigurationNo., TavernNo., NumberOfTaps, ConfiguredDate)
        {
        }
    }
}
