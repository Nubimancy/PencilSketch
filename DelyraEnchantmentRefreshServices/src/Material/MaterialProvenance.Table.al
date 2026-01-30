namespace Nubimancy.EnchantRefresh.Material;

table 60031 "Material Provenance"
{
    Caption = 'Material Provenance';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this provenance record.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the material item this provenance record is for.';
        }
        field(3; "Lot No."; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number this provenance applies to.';
        }
        field(10; "Supplier No."; Code[20])
        {
            Caption = 'Supplier No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the supplier who provided this material.';
        }
        field(11; "Supplier Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Supplier No.")));
            Caption = 'Supplier Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the supplier name.';
        }
        field(20; "Source Region"; Text[100])
        {
            Caption = 'Source Region';
            ToolTip = 'Specifies the geographic region where the material was sourced.';
        }
        field(21; "Harvest Date"; Date)
        {
            Caption = 'Harvest Date';
            ToolTip = 'Specifies the date the material was harvested.';
        }
        field(22; "Harvest Method"; Text[100])
        {
            Caption = 'Harvest Method';
            ToolTip = 'Specifies the method used to harvest this material.';
        }
        field(30; "Sustainability Certified"; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether this material has sustainability certification.';
        }
        field(31; "Certification Body"; Text[100])
        {
            Caption = 'Certification Body';
            ToolTip = 'Specifies the organization that issued the sustainability certification.';
        }
        field(32; "Certification No."; Code[20])
        {
            Caption = 'Certification No.';
            ToolTip = 'Specifies the sustainability certification number.';
        }
        field(33; "Certification Expiry"; Date)
        {
            Caption = 'Certification Expiry';
            ToolTip = 'Specifies the expiry date of the sustainability certification.';
        }
        field(40; "Ethically Sourced"; Boolean)
        {
            Caption = 'Ethically Sourced';
            ToolTip = 'Specifies whether this material meets ethical sourcing standards.';
        }
        field(41; "Endangered Status"; Option)
        {
            Caption = 'Endangered Status';
            OptionCaption = 'None,Watch,Limited,Endangered';
            OptionMembers = "None",Watch,Limited,Endangered;
            ToolTip = 'Specifies the conservation status of the material source.';
        }
        field(50; "Quality Grade"; Text[20])
        {
            Caption = 'Quality Grade';
            ToolTip = 'Specifies the quality grade of this material batch (e.g., Premium, Standard, Economy).';
        }
        field(51; "Batch Test Results"; Text[250])
        {
            Caption = 'Batch Test Results';
            ToolTip = 'Specifies the test results for this material batch.';
        }
        field(60; "Weltina Haven Source"; Boolean)
        {
            Caption = 'Weltina Haven Source';
            ToolTip = 'Specifies whether this material was sourced through Weltina''s Haven.';
        }
        field(70; "Seasonal Availability"; Text[100])
        {
            Caption = 'Seasonal Availability';
            ToolTip = 'Specifies the seasonal availability window for this material (e.g., Spring Equinox, Full Moon Silvara).';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(ItemKey; "Item No.", "Lot No.")
        {
        }
        key(SupplierKey; "Supplier No.")
        {
        }
    }
}
