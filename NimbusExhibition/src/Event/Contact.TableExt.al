namespace Nubimancy.Exhibition.Event;

tableextension 82000 ContactExt extends Contact
{
    fields
    {
        field(82000; "Relationship Tier"; Option)
        {
            Caption = 'Relationship Tier';
            ToolTip = 'Specifies the relationship tier level for this contact.';
            DataClassification = CustomerContent;
            OptionMembers = " ",Bronze,Silver,Gold,Platinum;
            OptionCaption = ' ,Bronze,Silver,Gold,Platinum';
        }
        field(82001; "Patron Classification"; Text[50])
        {
            Caption = 'Patron Classification';
            ToolTip = 'Specifies the patron classification for this contact.';
            DataClassification = CustomerContent;
        }
        field(82002; "Institutional Affiliation"; Text[100])
        {
            Caption = 'Institutional Affiliation';
            ToolTip = 'Specifies the institutional affiliation for this contact.';
            DataClassification = CustomerContent;
        }
    }
}
