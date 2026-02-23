namespace Nubimancy.EnchantmentRefreshServices.Integration;

table 60033 InboundServiceRequest
{
    Caption = 'Inbound Service Request';
    DataClassification = CustomerContent;
    DrillDownPageId = InboundServiceRequestList;
    LookupPageId = InboundServiceRequestList;

    fields
    {
        field(1; RequestNo; Code[20])
        {
            Caption = 'Request No.';
            NotBlank = true;
            ToolTip = 'Specifies the unique identifier for this inbound service request.';
        }
        field(2; SourceHero; Text[50])
        {
            Caption = 'Source Hero';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which hero''s extension raised this service request (e.g., Thorin).';
        }
        field(3; SourceRecordID; Text[250])
        {
            Caption = 'Source Record ID';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the record identifier in the source extension that triggered this request.';
        }
        field(10; ServiceType; Enum InboundServiceRequestType)
        {
            Caption = 'Service Type';
            ToolTip = 'Specifies the type of enchantment service being requested.';
        }
        field(20; RequestedDate; Date)
        {
            Caption = 'Requested Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date by which the service is requested to be completed.';
        }
        field(21; ReceivedDateTime; DateTime)
        {
            Caption = 'Received Date/Time';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the date and time this inbound request was received by the Enchantment Refresh Services.';
        }
        field(30; Status; Enum InboundServiceRequestStatus)
        {
            Caption = 'Status';
            ToolTip = 'Specifies the current processing status of this inbound service request.';
        }
        field(40; BarrelNo; Code[20])
        {
            Caption = 'Barrel No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the barrel number when the request is for barrel re-enchantment.';
        }
        field(41; BarrelDescription; Text[100])
        {
            Caption = 'Barrel Description';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the description of the barrel requiring re-enchantment.';
        }
        field(42; CurrentEnchantmentType; Text[50])
        {
            Caption = 'Current Enchantment Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the current enchantment type on the barrel at the time of request.';
        }
        field(50; LinkedRefreshOrderNo; Code[20])
        {
            Caption = 'Linked Refresh Order No.';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the Refresh Order created in response to this inbound request.';
        }
        field(60; RequestedByUserID; Text[50])
        {
            Caption = 'Requested By User ID';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the user ID in the source extension who triggered this request.';
        }
        field(70; Notes; Text[250])
        {
            Caption = 'Notes';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies any additional notes provided with this inbound service request.';
        }
    }

    keys
    {
        key(PK; RequestNo)
        {
            Clustered = true;
        }
        key(StatusKey; Status, RequestedDate)
        {
        }
        key(SourceKey; SourceHero, ServiceType, Status)
        {
        }
        key(BarrelKey; BarrelNo, RequestedDate)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; RequestNo, SourceHero, ServiceType, Status, RequestedDate)
        {
        }
        fieldgroup(Brick; RequestNo, ServiceType, Status, RequestedDate)
        {
        }
    }

    /// Marks the request as In Progress and links it to the created refresh order.
    procedure LinkToRefreshOrder(RefreshOrderNo: Code[20])
    begin
        Rec.LinkedRefreshOrderNo := RefreshOrderNo;
        Rec.Status := Rec.Status::InProgress;
        Rec.Modify(true);
    end;

    /// Marks the request as Completed.
    procedure MarkCompleted()
    begin
        Rec.Status := Rec.Status::Completed;
        Rec.Modify(true);
    end;
}
