namespace Nubimancy.PatronAuction.Provenance;

table 57023 ComponentProvenance
{
    Caption = 'Component Provenance';
    DataClassification = CustomerContent;

    fields
    {
        field(1; EntryNo.; Integer)
        {
            Caption = 'Entry No.';
            ToolTip = 'Specifies the unique entry number for the provenance record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(2; LotNo.; Code[20])
        {
            Caption = 'Lot No.';
            ToolTip = 'Specifies the auction lot associated with this provenance record.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(3; HarvestingLogEntryNo.; Integer)
        {
            Caption = 'Harvesting Log Entry No.';
            ToolTip = 'Specifies the related harvesting log entry.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(4; SpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of the component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(5; CreatureCode; Code[20])
        {
            Caption = 'Creature Code';
            ToolTip = 'Specifies the individual creature source.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(6; ComponentType; Text[50])
        {
            Caption = 'Component Type';
            ToolTip = 'Specifies the type of component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(7; CollectionDate; Date)
        {
            Caption = 'Collection Date';
            ToolTip = 'Specifies the date the component was collected.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(8; CollectionMethod; Text[100])
        {
            Caption = 'Collection Method';
            ToolTip = 'Specifies the method used for collection.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(9; OriginRegion; Text[100])
        {
            Caption = 'Origin Region';
            ToolTip = 'Specifies the origin region of the component.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(10; ConservationStatus; Enum "Conservation Status")
        {
            Caption = 'Conservation Status';
            ToolTip = 'Specifies the conservation status of the source species.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(11; SustainabilityCertified; Boolean)
        {
            Caption = 'Sustainability Certified';
            ToolTip = 'Specifies whether this component is sustainability certified.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(12; ProvenanceStatus; Enum "Provenance Status")
        {
            Caption = 'Provenance Status';
            ToolTip = 'Specifies the current provenance documentation status.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(13; BuyerNo.; Code[20])
        {
            Caption = 'Buyer No.';
            ToolTip = 'Specifies the customer number of the buyer after transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
            TableRelation = Customer."No.";
        }
        field(14; TransferDate; Date)
        {
            Caption = 'Transfer Date';
            ToolTip = 'Specifies the date of ownership transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(15; TransferPrice; Decimal)
        {
            Caption = 'Transfer Price';
            ToolTip = 'Specifies the price at transfer.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(16; "Quantity"; Decimal)
        {
            Caption = 'Quantity';
            ToolTip = 'Specifies the quantity of this component in the provenance chain.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(17; SourcePercentage; Decimal)
        {
            Caption = 'Source Percentage';
            ToolTip = 'Specifies the percentage contribution from this source creature.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
        field(18; AuthenticationReference; Text[100])
        {
            Caption = 'Authentication Reference';
            ToolTip = 'Specifies the authentication reference from Delyra Art of Facts.';
            ApplicationArea = All;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(LotKey; "Lot No.")
        {
        }
        key(HarvestKey; "Harvesting Log Entry No.")
        {
        }
    }
}
