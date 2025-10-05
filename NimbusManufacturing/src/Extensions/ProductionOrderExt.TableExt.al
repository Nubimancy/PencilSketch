namespace Nimbus.Manufacturing.Extensions;

using Microsoft.Manufacturing.Document;

tableextension 83003 NIMProductionOrderExt extends "Production Order"
{
    fields
    {
        field(83000; NIMCustomEnchantmentRequest; Text[250])
        {
            Caption = 'Custom Enchantment Request';
            DataClassification = CustomerContent;
        }
        field(83001; NIMTargetQualityGrade; Option)
        {
            Caption = 'Target Quality Grade';
            OptionMembers = " ",Poor,Fair,Good,Excellent,Masterwork;
            OptionCaption = ' ,Poor,Fair,Good,Excellent,Masterwork';
            DataClassification = CustomerContent;
        }
        field(83002; NIMAssignedCrafterResourceNo; Code[20])
        {
            Caption = 'Assigned Crafter Resource No.';
            TableRelation = Resource;
            DataClassification = CustomerContent;
        }
        field(83003; NIMScheduledCastingDateTime; DateTime)
        {
            Caption = 'Scheduled Casting Date Time';
            DataClassification = CustomerContent;
        }
        field(83004; NIMMoonPhaseAtCreation; Text[30])
        {
            Caption = 'Moon Phase at Creation';
            DataClassification = CustomerContent;
        }
        field(83005; NIMQualityInspectionNo; Code[20])
        {
            Caption = 'Quality Inspection No.';
            TableRelation = "Quality Inspection Result";
            DataClassification = CustomerContent;
        }
    }
}
