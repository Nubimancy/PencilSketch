namespace Nubimancy.AleQuality.Brewery;

using Nubimancy.AleQuality.Quality;

tableextension 62034 "Vendor Ale Quality Ext" extends Vendor
{
    fields
    {
        field(62010; "Brewery Quality Trend Score %"; Decimal)
        {
            Caption = 'Brewery Quality Trend Score %';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current quality trend score for this brewery partner.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 1;
        }
        field(62011; "Brewery Certification Status"; Text[30])
        {
            Caption = 'Brewery Certification Status';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Caskwarden certification status (e.g., Certified - High Quality, Under Review).';
        }
        field(62012; "Brewing Specializations"; Text[250])
        {
            Caption = 'Brewing Specializations';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the brewing specializations of this brewery partner (e.g., Traditional Dwarven, Fire-Brewed).';
        }
        field(62013; "Is Brewery Partner"; Boolean)
        {
            Caption = 'Is Brewery Partner';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether this vendor is a brewery partner in the Port & Pour network.';
        }
        field(62014; "Last Quality Review Date"; Date)
        {
            Caption = 'Last Quality Review Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date of the last quality review for this brewery partner.';
        }
        field(62015; "Total Batches Delivered"; Integer)
        {
            Caption = 'Total Batches Delivered';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the total number of batches delivered by this brewery.';
            MinValue = 0;
        }
    }
}
