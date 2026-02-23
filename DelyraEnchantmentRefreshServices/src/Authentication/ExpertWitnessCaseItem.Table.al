namespace Nubimancy.EnchantRefresh.Authentication;

table 60036 ExpertWitnessCaseItem
{
    Caption = 'Expert Witness Case Item';
    DataClassification = CustomerContent;

    fields
    {
        field(1; CaseNo; Code[20])
        {
            Caption = 'Case No.';
            TableRelation = ExpertWitnessCase.CaseNo;
            ToolTip = 'Specifies the expert witness case this item belongs to.';
        }
        field(2; LineNo; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number of this item within the case.';
        }
        field(10; AuthRequestNo; Code[20])
        {
            Caption = 'Auth Request No.';
            DataClassification = CustomerContent;
            TableRelation = ExternalAuthRequest.RequestNo;
            ToolTip = 'Specifies the authentication request serving as evidence for this line item. Links to the specific item whose enchantment authenticity is under dispute.';
        }
        field(11; ItemDescription; Text[250])
        {
            Caption = 'Item Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the description of the item under dispute on this line.';

            trigger OnValidate()
            begin
                // Allow a manual description even when no auth request is linked (e.g. for items not in the system).
            end;
        }
        field(20; AssessmentConclusion; Text[2048])
        {
            Caption = 'Assessment Conclusion';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies Delyra''s expert conclusion regarding the enchantment authenticity or quality of this item, as it will appear in the testimony.';
        }
        field(30; AuthRequestStatus; Enum AuthRequestStatus)
        {
            Caption = 'Auth Request Status';
            DataClassification = CustomerContent;
            Editable = false;
            ToolTip = 'Specifies the current status of the linked authentication request. Populated automatically from the linked request.';

            trigger OnValidate()
            begin
                // Read-only flow-through field; value is refreshed via RefreshFromAuthRequest.
            end;
        }
    }

    keys
    {
        key(PK; CaseNo, LineNo)
        {
            Clustered = true;
        }
        key(AuthRequestKey; AuthRequestNo)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; CaseNo, LineNo, AuthRequestNo, ItemDescription)
        {
        }
    }

    /// Refreshes the AuthRequestStatus field from the linked ExternalAuthRequest record.
    procedure RefreshFromAuthRequest()
    var
        AuthRequest: Record ExternalAuthRequest;
    begin
        if Rec.AuthRequestNo = '' then begin
            Rec.AuthRequestStatus := Rec.AuthRequestStatus::" ";
            exit;
        end;
        if AuthRequest.Get(Rec.AuthRequestNo) then
            Rec.AuthRequestStatus := AuthRequest.Status;
    end;

    trigger OnInsert()
    begin
        RefreshFromAuthRequest();
    end;
}
