namespace Nubimancy.AleQuality.Quality;

tableextension 62033 "Location Ale Ext" extends Location
{
    fields
    {
        field(62000; "Quality Checkpoint Code"; Code[20])
        {
            Caption = 'Quality Checkpoint Code';
            DataClassification = CustomerContent;
            TableRelation = "Quality Checkpoint".Code;
            ToolTip = 'Specifies the quality checkpoint role for this location (e.g., Brewery Seal, Hub Receipt).';
        }
        field(62001; "Quality Checkpoint Role"; Text[30])
        {
            Caption = 'Quality Checkpoint Role';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the checkpoint role description (Brewery, Hub, Transit, Tavern).';
        }
    }
}
