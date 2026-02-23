namespace Nubimancy.AleQuality.Quality;

table 62021 ClericalPurificationLog
{
    Caption = 'Clerical Purification Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; LogNo; Code[20])
        {
            Caption = 'Log No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this clerical purification log entry.';
        }
        field(2; BarrelNo; Code[20])
        {
            Caption = 'Barrel No.';
            DataClassification = CustomerContent;
            TableRelation = BarrelAsset."No.";
            ToolTip = 'Specifies the barrel that received the clerical purification blessing.';
        }
        field(3; BatchNo; Code[20])
        {
            Caption = 'Batch No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the ale batch that received the clerical purification blessing.';
        }
        field(10; OfficiatingCleric; Text[100])
        {
            Caption = 'Officiating Cleric';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name and order of the officiating cleric who performed the blessing.';
        }
        field(11; ClericCredentialCode; Code[20])
        {
            Caption = 'Cleric Credential Code';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the credential or certification code of the officiating cleric, used for validation.';
        }
        field(20; BlessingDate; Date)
        {
            Caption = 'Blessing Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date the purification blessing was performed.';
        }
        field(21; RitualPerformed; Text[100])
        {
            Caption = 'Ritual Performed';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the specific purification ritual or blessing ceremony performed.';
        }
        field(30; Result; Enum ClericalBlessingResult)
        {
            Caption = 'Result';
            ToolTip = 'Specifies the outcome of the clerical purification blessing.';
        }
        field(31; ResultNotes; Text[250])
        {
            Caption = 'Result Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies additional notes about the blessing result or any ritual observations.';
        }
        field(40; CertificationTierAssigned; Enum PremiumCertificationTier)
        {
            Caption = 'Certification Tier Assigned';
            ToolTip = 'Specifies the premium certification tier assigned to the barrel or batch following a successful blessing.';
        }
        field(50; LinkedBatchQualityEntryNo; Integer)
        {
            Caption = 'Linked Batch Quality Entry No.';
            DataClassification = CustomerContent;
            TableRelation = BatchQualityRecord."Entry No.";
            ToolTip = 'Specifies the batch quality record that was updated as a result of this blessing.';
        }
    }

    keys
    {
        key(PK; LogNo)
        {
            Clustered = true;
        }
        key(BarrelKey; BarrelNo, BlessingDate)
        {
        }
        key(BatchKey; BatchNo, BlessingDate)
        {
        }
        key(ResultKey; Result, BlessingDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; LogNo, BarrelNo, BatchNo, BlessingDate, Result)
        {
        }
    }
}
