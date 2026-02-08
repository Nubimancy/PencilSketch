namespace Nubimancy.Exhibition.Event;

using Nubimancy.Exhibition.CRM;

tableextension 82000 ContactExt extends Contact
{
    fields
    {
        field(82000; NIMRelationshipTier; Enum RelationshipTier)
        {
            Caption = 'Relationship Tier';
            ToolTip = 'Specifies the relationship tier level for this contact based on engagement and contributions.';
            DataClassification = CustomerContent;
        }
        field(82001; NIMPatronClassification; Enum PatronClassification)
        {
            Caption = 'Patron Classification';
            ToolTip = 'Specifies the patron classification level for this contact.';
            DataClassification = CustomerContent;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by NIMRelationshipTier field. Both fields represent the same concept; use RelationshipTier going forward.';
            ObsoleteTag = '1.0';
        }
        field(82002; NIMInstitutionalAffiliation; Text[100])
        {
            Caption = 'Institutional Affiliation';
            ToolTip = 'Specifies the institutional affiliation for this contact.';
            DataClassification = CustomerContent;
        }
    }
}
