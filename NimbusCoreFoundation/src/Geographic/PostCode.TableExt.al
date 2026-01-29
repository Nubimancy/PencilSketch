namespace Nubimancy.CoreFoundation.Geographic;

tableextension 80001 "Post Code Ext" extends "Post Code"
{
    fields
    {
        field(80000; "City Code"; Code[20])
        {
            Caption = 'City Code';
            DataClassification = CustomerContent;
            TableRelation = City.Code;
            ToolTip = 'Specifies the Nubimancy city code linked to this post code for trade rules and cultural context.';
        }
    }
}
