namespace Nubimancy.CreatureCare.Tracking;

using Microsoft.Projects.Resources;
using Nubimancy.CreatureCare.Species;

tableextension 56000 ResourceCreatureExt. extends Resource
{
    fields
    {
        field(56000; PTESpeciesCode; Code[20])
        {
            Caption = 'Species Code';
            ToolTip = 'Specifies the species of this creature.';
            DataClassification = CustomerContent;
            TableRelation = "Species Profile"."Species Code";
        }
        field(56001; PTECreatureName; Text[100])
        {
            Caption = 'Creature Name';
            ToolTip = 'Specifies the individual name of the creature.';
            DataClassification = CustomerContent;
        }
        field(56002; PTELifecycleStage; Enum "Lifecycle Stage")
        {
            Caption = 'Lifecycle Stage';
            ToolTip = 'Specifies the current lifecycle stage of the creature.';
            DataClassification = CustomerContent;
        }
        field(56003; PTEHealthStatus; Enum "Health Status")
        {
            Caption = 'Health Status';
            ToolTip = 'Specifies the current health status of the creature.';
            DataClassification = CustomerContent;
        }
        field(56004; PTEBehavioralState; Enum "Behavioral State")
        {
            Caption = 'Behavioral State';
            ToolTip = 'Specifies the current behavioral state of the creature.';
            DataClassification = CustomerContent;
        }
        field(56005; PTEConservationPriority; Enum "Conservation Priority")
        {
            Caption = 'Conservation Priority';
            ToolTip = 'Specifies the conservation priority of this creature species.';
            DataClassification = CustomerContent;
        }
        field(56010; PTEDateofBirth; Date)
        {
            Caption = 'Date of Birth';
            ToolTip = 'Specifies the date of birth or hatch date of the creature.';
            DataClassification = CustomerContent;
        }
        field(56011; PTEDateAcquired; Date)
        {
            Caption = 'Date Acquired';
            ToolTip = 'Specifies when this creature was acquired.';
            DataClassification = CustomerContent;
        }
        field(56012; PTEAcquisitionMethod; Text[100])
        {
            Caption = 'Acquisition Method';
            ToolTip = 'Specifies how the creature was acquired (bred, rescued, traded, donated).';
            DataClassification = CustomerContent;
        }
        field(56013; PTEOriginProvenance; Text[250])
        {
            Caption = 'Origin Provenance';
            ToolTip = 'Specifies the provenance and origin history of the creature.';
            DataClassification = CustomerContent;
        }
        field(56020; "Gender"; Text[20])
        {
            Caption = 'Gender';
            ToolTip = 'Specifies the gender of the creature.';
            DataClassification = CustomerContent;
        }
        field(56021; PTEBreedingEligible; Boolean)
        {
            Caption = 'Breeding Eligible';
            ToolTip = 'Specifies whether this creature is eligible for breeding programs.';
            DataClassification = CustomerContent;
        }
        field(56022; PTEReproductiveStatus; Text[50])
        {
            Caption = 'Reproductive Status';
            ToolTip = 'Specifies the current reproductive status of the creature.';
            DataClassification = CustomerContent;
        }
        field(56030; PTEChronicConditions; Text[250])
        {
            Caption = 'Chronic Conditions';
            ToolTip = 'Specifies any chronic health conditions this creature has.';
            DataClassification = CustomerContent;
        }
        field(56031; PTELastVetExamDate; Date)
        {
            Caption = 'Last Vet Exam Date';
            ToolTip = 'Specifies the date of the most recent veterinary examination.';
            DataClassification = CustomerContent;
        }
        field(56032; PTEMedicalClearance; Boolean)
        {
            Caption = 'Medical Clearance';
            ToolTip = 'Specifies whether this creature has current medical clearance.';
            DataClassification = CustomerContent;
        }
        field(56040; PTEStressLevel; Integer)
        {
            Caption = 'Stress Level';
            ToolTip = 'Specifies the current stress level indicator (0-10).';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 10;
        }
        field(56041; "Temperament"; Text[50])
        {
            Caption = 'Temperament';
            ToolTip = 'Specifies the general temperament of the creature.';
            DataClassification = CustomerContent;
        }
    }
}
