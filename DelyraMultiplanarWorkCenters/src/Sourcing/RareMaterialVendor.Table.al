namespace Nubimancy.MultiPlanar.Sourcing;

table 59009 RareMaterialVendor
{
    Caption = 'Rare Material Vendor';
    DataClassification = CustomerContent;
    LookupPageId = RareMaterialVendorList;
    DrillDownPageId = RareMaterialVendorList;

    fields
    {
        field(1; VendorNo; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique code identifying this exotic material supplier.';
        }
        field(2; VendorName; Text[100])
        {
            Caption = 'Vendor Name';
            NotBlank = true;
            ToolTip = 'Specifies the name of the rare material vendor or supplier.';
        }
        field(10; Realm; Text[100])
        {
            Caption = 'Realm';
            ToolTip = 'Specifies the realm or region where this vendor operates (e.g., Ashford volcanic fields, Frostmere ice caverns).';
        }
        field(11; RealmCode; Code[20])
        {
            Caption = 'Realm Code';
            TableRelation = "Country/Region".Code;
            ToolTip = 'Specifies the BC Country/Region code for the vendor''s realm, linking to NimbusCore realm data.';
        }
        field(20; Specialisation; Text[250])
        {
            Caption = 'Specialisation';
            ToolTip = 'Specifies the vendor''s material specialisation (e.g., volcanic crystals, dream-infused herbs, dimensional ores).';
        }
        field(30; EthicalSourcingCertified; Boolean)
        {
            Caption = 'Ethical Sourcing Certified';
            ToolTip = 'Specifies whether this vendor holds an ethical sourcing certification for responsible material harvesting.';
        }
        field(31; EthicalCertificationRef; Text[100])
        {
            Caption = 'Ethical Certification Ref.';
            ToolTip = 'Specifies the reference number or authority for the ethical sourcing certification.';
        }
        field(40; ReliabilityRating; Decimal)
        {
            Caption = 'Reliability Rating';
            MinValue = 0;
            MaxValue = 10;
            DecimalPlaces = 1 : 1;
            ToolTip = 'Specifies the vendor reliability rating from 0.0 (unreliable) to 10.0 (highly reliable), based on delivery performance and material quality.';

            trigger OnValidate()
            begin
                if (Rec.ReliabilityRating < 0) or (Rec.ReliabilityRating > 10) then
                    Error(ReliabilityRangeErr, Rec.FieldCaption(ReliabilityRating));
            end;
        }
        field(50; ContactName; Text[100])
        {
            Caption = 'Contact Name';
            ToolTip = 'Specifies the primary contact name for this vendor.';
        }
        field(51; ContactEmail; Text[250])
        {
            Caption = 'Contact Email';
            ToolTip = 'Specifies the contact email or magical communication address for this vendor.';
        }
        field(52; BCVendorNo; Code[20])
        {
            Caption = 'BC Vendor No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the linked BC Vendor record once the vendor has been formally onboarded.';
        }
        field(60; Status; Enum VendorStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current onboarding status of this vendor (Prospect, Under Evaluation, Approved, Suspended, Rejected).';
        }
        field(70; OnboardingDate; Date)
        {
            Caption = 'Onboarding Date';
            ToolTip = 'Specifies the date this vendor was approved and formally onboarded.';
        }
        field(71; LastReviewDate; Date)
        {
            Caption = 'Last Review Date';
            ToolTip = 'Specifies the date this vendor record was last reviewed for reliability and compliance.';
        }
        field(80; Notes; Text[500])
        {
            Caption = 'Notes';
            ToolTip = 'Specifies additional notes about this vendor, such as collection territory restrictions or seasonal availability.';
        }
    }

    keys
    {
        key(PK; VendorNo)
        {
            Clustered = true;
        }
        key(ByStatus; Status, ReliabilityRating)
        {
        }
        key(ByRealm; RealmCode, Status)
        {
        }
        key(ByEthical; EthicalSourcingCertified, Status)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; VendorNo, VendorName, Realm, Status, ReliabilityRating)
        {
        }
    }

    var
        ReliabilityRangeErr: Label '%1 must be between 0.0 and 10.0.', Comment = '%1 = Reliability Rating field caption';
}
