namespace Nubimancy.EnchantRefresh.Material;

using Delyra.EnchantmentRefresh;

table 60031 MaterialProvenance
{
    Caption = 'Material Provenance';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for this provenance record.';
        }
        field(2; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            ToolTip = 'Specifies the material item this provenance record is for.';
        }
        field(3; LotNo; Code[50])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the lot number this provenance applies to.';
        }
        field(10; SupplierNo; Code[20])
        {
            Caption = 'Supplier No.';
            TableRelation = Vendor."No.";
            ToolTip = 'Specifies the supplier who provided this material.';
        }
        field(11; SupplierName; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field(SupplierNo)));
            Caption = 'Supplier Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the supplier name.';
        }
        field(20; SourceRegion; Text[100])
        {
            Caption = 'Source Region';
            ToolTip = 'Specifies the geographic region where the material was sourced.';
        }
        field(21; HarvestDate; Date)
        {
            Caption = 'Harvest Date';
            ToolTip = 'Specifies the date the material was harvested.';
        }
        field(22; HarvestMethod; Text[100])
        {
            Caption = 'Harvest Method';
            ToolTip = 'Specifies the method used to harvest this material.';
        }
        field(30; SustainabilityCertified; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether this material has sustainability certification.';
        }
        field(31; CertificationBody; Text[100])
        {
            Caption = 'Certification Body';
            ToolTip = 'Specifies the organization that issued the sustainability certification.';
        }
        field(32; CertificationNo; Code[20])
        {
            Caption = 'Certification No.';
            ToolTip = 'Specifies the sustainability certification number.';
        }
        field(33; CertificationExpiry; Date)
        {
            Caption = 'Certification Expiry';
            ToolTip = 'Specifies the expiry date of the sustainability certification.';
        }
        field(40; EthicallySourced; Boolean)
        {
            Caption = 'Ethically Sourced';
            ToolTip = 'Specifies whether this material meets ethical sourcing standards.';
        }
        field(41; EndangeredStatus; Option)
        {
            Caption = 'Endangered Status';
            OptionCaption = 'None,Watch,Limited,Endangered';
            OptionMembers = "None",Watch,Limited,Endangered;
            ToolTip = 'Specifies the conservation status of the material source.';
        }
        field(50; QualityGrade; Text[20])
        {
            Caption = 'Quality Grade';
            ToolTip = 'Specifies the quality grade of this material batch (e.g., Premium, Standard, Economy).';
        }
        field(51; BatchTestResults; Text[250])
        {
            Caption = 'Batch Test Results';
            ToolTip = 'Specifies the test results for this material batch.';
        }
        field(60; WeltinaHavenSource; Boolean)
        {
            Caption = 'Weltina Haven Source';
            ToolTip = 'Specifies whether this material was sourced through Weltina''s Haven.';
        }
        field(70; SeasonalAvailability; Text[100])
        {
            Caption = 'Seasonal Availability';
            ToolTip = 'Specifies the seasonal availability window for this material (e.g., Spring Equinox, Full Moon Silvara).';
        }
    }

    keys
    {
        key(PK; EntryNo)
        {
            Clustered = true;
        }
        key(ItemKey; ItemNo, LotNo)
        {
        }
        key(SupplierKey; SupplierNo)
        {
        }
    }

    /// Tracks provenance for a material batch.
    procedure TrackProvenance(pItemNo: Code[20]; pLotNo: Code[50]; pOriginLocation: Code[10]; pHarvestDate: Date; pMoonPhase: Code[20])
    var
        IntEvents: Codeunit IntegrationEvents;
        IsHandled: Boolean;
    begin
        IntEvents.OnBeforeTrackProvenance(pItemNo, pLotNo, pOriginLocation, pHarvestDate, pMoonPhase, IsHandled);
        if IsHandled then
            exit;

        // Create or update provenance record
        Rec.Init();
        Rec.ItemNo := pItemNo;
        Rec.LotNo := pLotNo;
        Rec.SourceRegion := pOriginLocation;
        Rec.HarvestDate := pHarvestDate;
        Rec.SeasonalAvailability := pMoonPhase;
        Rec.Insert(true);
    end;
}
