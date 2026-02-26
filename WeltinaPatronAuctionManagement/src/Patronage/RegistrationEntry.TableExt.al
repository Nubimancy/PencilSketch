namespace Nubimancy.PatronAuction.Patronage;

using Nubimancy.Exhibition.Event;
using Nubimancy.Exhibition.CRM;

/// <summary>
/// Extends RegistrationEntry with patron auction and conservation compliance fields.
/// Adds patron classification, conservation pledge amount, and ethical harvesting certification
/// so that event registrations for Weltina's auction patrons carry conservation commitment data.
/// </summary>
tableextension 57040 WeltinaPatronRegistration extends RegistrationEntry
{
    fields
    {
        field(57040; PatronClassification; Enum PatronClassification)
        {
            Caption = 'Patron Classification';
            ToolTip = 'Specifies the patron tier classification for this registration (General, Contributing, Supporting, or Major Patron).';
            DataClassification = CustomerContent;
        }
        field(57041; ConservationPledgeAmount; Decimal)
        {
            Caption = 'Conservation Pledge Amount';
            ToolTip = 'Specifies the conservation pledge amount committed by the patron at registration.';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(57042; EthicalHarvestingCertified; Boolean)
        {
            Caption = 'Ethical Harvesting Certified';
            ToolTip = 'Specifies whether the patron has been certified as compliant with Weltina''s ethical harvesting standards.';
            DataClassification = CustomerContent;
        }
    }
}
