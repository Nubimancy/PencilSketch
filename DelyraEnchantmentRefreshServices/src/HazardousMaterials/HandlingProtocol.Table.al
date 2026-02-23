namespace Nubimancy.EnchantRefresh.HazardousMaterials;

table 60019 HandlingProtocol
{
    Caption = 'Handling Protocol';
    DataClassification = CustomerContent;
    DrillDownPageId = HandlingProtocolList;
    LookupPageId = HandlingProtocolList;

    fields
    {
        field(1; ProtocolCode; Code[20])
        {
            Caption = 'Protocol Code';
            ToolTip = 'Specifies the unique code for this handling protocol.';
        }
        field(2; DangerClass; Enum DangerousMaterialClass)
        {
            Caption = 'Danger Class';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the dangerous material class this protocol applies to.';
        }
        field(10; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies a brief description of this handling protocol.';
        }
        field(20; RequiredSteps; Text[2048])
        {
            Caption = 'Required Steps';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the mandatory handling steps that must be followed when working with this material class (e.g., "1. Wear containment gloves. 2. Use sealed workspace. 3. Counter-curse preparation.").';
        }
        field(30; ContainmentType; Text[100])
        {
            Caption = 'Containment Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the containment equipment or environment required (e.g., Sealed Arcane Box, Ward-Protected Chamber, Null-Magic Container).';
        }
        field(40; SpecialistCertificationRequired; Code[20])
        {
            Caption = 'Specialist Certification Required';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the certification code that an assigned enchanter must hold to work with materials under this danger class.';
        }
        field(50; EmergencyProcedure; Text[1024])
        {
            Caption = 'Emergency Procedure';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the emergency response procedure if containment is breached.';
        }
    }

    keys
    {
        key(PK; ProtocolCode)
        {
            Clustered = true;
        }
        key(DangerClassKey; DangerClass)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; ProtocolCode, DangerClass, Description)
        {
        }
    }

    /// Returns the handling protocol for a given danger class.
    /// Returns false if no protocol is defined for that class.
    procedure GetProtocolForClass(DangerClassValue: Enum DangerousMaterialClass; var Protocol: Record HandlingProtocol): Boolean
    begin
        Protocol.SetRange(DangerClass, DangerClassValue);
        exit(Protocol.FindFirst());
    end;
}
