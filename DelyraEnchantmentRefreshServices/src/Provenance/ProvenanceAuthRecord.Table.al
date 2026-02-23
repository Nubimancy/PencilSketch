namespace Nubimancy.EnchantmentRefreshServices.Integration;

/// <summary>
/// Stores inbound provenance data received from WeltinaPatronAuctionManagement for authentication.
/// When an auction lot is finalised in Weltina's system, the ProvenanceAuthSubscriber creates a record
/// here and advances it through Delyra's DIM-CERT certification workflow.
/// Buyers receive the resulting certificate (CertificateNo) alongside their auction purchase as proof
/// of authenticated origin and sustainability compliance.
/// </summary>
table 60032 ProvenanceAuthRecord
{
    Caption = 'Provenance Auth Record';
    DataClassification = CustomerContent;

    fields
    {
        field(1; AuthNo; Code[20])
        {
            Caption = 'Auth No.';
            ToolTip = 'Specifies the unique identifier for this provenance authentication request.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(2; SourceHero; Text[50])
        {
            Caption = 'Source Hero';
            ToolTip = 'Specifies the hero business that originated this provenance request (e.g., "Weltina").';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; SourceLotNo; Code[20])
        {
            Caption = 'Source Lot No.';
            ToolTip = 'Specifies the auction lot number in WeltinaPatronAuctionManagement that this authentication relates to.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; ComponentType; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of magical component being authenticated (e.g., "Feather", "Scale", "Horn Fragment").';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species code of the creature from which the component was obtained.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; HarvestDate; Date)
        {
            Caption = 'Harvest Date';
            ToolTip = 'Specifies the date on which the component was harvested from the source creature.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; SustainabilityCertified; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether Weltina''s conservation team has certified this component as sustainably sourced.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; CollectionMethod; Text[100])
        {
            Caption = 'Collection Method';
            ToolTip = 'Specifies the collection method used by Weltina''s wardens (e.g., "Natural molting", "Ethical extraction").';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; OriginRegion; Text[100])
        {
            Caption = 'Origin Region';
            ToolTip = 'Specifies the geographic region of origin for the source creature.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; CertificationStatus; Enum ProvenanceCertificationStatus)
        {
            Caption = 'Certification Status';
            ToolTip = 'Specifies the current status of Delyra''s authentication and certification workflow for this record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; CertificateNo; Code[20])
        {
            Caption = 'Certificate No.';
            ToolTip = 'Specifies the DIM-CERT certificate number issued upon successful authentication. Populated once certification is complete.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; ReceivedDateTime; DateTime)
        {
            Caption = 'Received Date/Time';
            ToolTip = 'Specifies the date and time this provenance record was received from Weltina''s system.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; AssignedEnchanter; Code[20])
        {
            Caption = 'Assigned Enchanter';
            ToolTip = 'Specifies the Delyra staff member assigned to verify and authenticate this provenance record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = "User Setup"."User ID";
        }
    }

    keys
    {
        key(PK; AuthNo)
        {
            Clustered = true;
        }
        key(LotKey; SourceLotNo)
        {
        }
        key(StatusKey; CertificationStatus, ReceivedDateTime)
        {
        }
    }
}
