namespace Nubimancy.Exhibition.Event;

tableextension 82000 ContactExt extends Contact
{
    fields
    {
        field(82000; NIMRelationshipTier; Option)
        {
            Caption = 'Relationship Tier';
            ToolTip = 'Specifies the relationship tier level for this contact.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Bronze,Silver,Gold,Platinum;
            OptionCaption = ' ,Bronze,Silver,Gold,Platinum';
        }
        field(82001; NIMPatronClassification; Enum PatronClassification)
        {
            Caption = 'Patron Classification';
            ToolTip = 'Specifies the patron classification level for this contact.';
            DataClassification = CustomerContent;
        }
        field(82002; NIMInstitutionalAffiliation; Text[100])
        {
            Caption = 'Institutional Affiliation';
            ToolTip = 'Specifies the institutional affiliation for this contact.';
            DataClassification = CustomerContent;
        }
    }
}
