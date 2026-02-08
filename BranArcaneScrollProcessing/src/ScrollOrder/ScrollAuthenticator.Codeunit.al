namespace Nubimancy.ArcaneScroll.ScrollOrder;

using Bran.ScrollProcessing;

codeunit 51004 ScrollAuthenticator
{
    Caption = 'Scroll Authenticator';

    var
        UnauthenticatedMsg: Label 'Unauthenticated scroll order requires verification. Sender signature: %1.', Comment = '%1 = Signature';
        AuthenticatedMsg: Label 'Scroll authenticated successfully for sender: %1.', Comment = '%1 = Sender Name';

    procedure AuthenticateScroll(var ScrollOrder: Record "Scroll Order")
    var
        ScrollSender: Record "Scroll Sender";
        IsAuthenticated: Boolean;
        IntEvents: Codeunit IntegrationEvents;
        AuthStatus: Enum "Scroll Auth Status";
        IsHandled: Boolean;
    begin
        AuthStatus := ScrollOrder."Auth. Status";
        IntEvents.OnBeforeAuthenticateScroll(ScrollOrder."Sender Code", ScrollOrder."Sender Signature", AuthStatus, IsHandled);
        if IsHandled then begin
            ScrollOrder."Auth. Status" := AuthStatus;
            if AuthStatus = ScrollOrder."Auth. Status"::Authenticated then
                ScrollOrder."Order Status" := ScrollOrder."Order Status"::Authenticated
            else
                ScrollOrder."Order Status" := ScrollOrder."Order Status"::"Pending Manual Review";
            exit;
        end;

        if ScrollOrder."Sender Signature" = '' then begin
            ScrollOrder."Auth. Status" := ScrollOrder."Auth. Status"::Unauthenticated;
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::"Pending Manual Review";
            exit;
        end;

        IsAuthenticated := false;
        ScrollSender.SetRange(Enabled, true);
        ScrollSender.SetLoadFields("Authentication Key", Code, Realm);
        if ScrollSender.FindSet() then
            repeat
                if ValidateSignature(ScrollOrder."Sender Signature", ScrollSender."Authentication Key") then begin
                    IsAuthenticated := true;
                    ScrollOrder."Sender Code" := ScrollSender.Code;
                    ScrollOrder."Source Realm" := ScrollSender.Realm;
                    UpdateSenderStats(ScrollSender);
                end;
            until (ScrollSender.Next() = 0) or IsAuthenticated;

        if IsAuthenticated then begin
            ScrollOrder."Auth. Status" := ScrollOrder."Auth. Status"::Authenticated;
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::Authenticated;
        end else begin
            ScrollOrder."Auth. Status" := ScrollOrder."Auth. Status"::Unauthenticated;
            ScrollOrder."Order Status" := ScrollOrder."Order Status"::"Pending Manual Review";
        end;

        AuthStatus := ScrollOrder."Auth. Status";
        IntEvents.OnAfterAuthenticateScroll(ScrollOrder."Sender Code", ScrollOrder."Sender Signature", AuthStatus);
        ScrollOrder."Auth. Status" := AuthStatus;
    end;

    procedure ManuallyAuthenticate(var ScrollOrder: Record "Scroll Order")
    begin
        ScrollOrder.TestField("Auth. Status", ScrollOrder."Auth. Status"::Unauthenticated);
        ScrollOrder."Auth. Status" := ScrollOrder."Auth. Status"::Authenticated;
        ScrollOrder."Order Status" := ScrollOrder."Order Status"::Authenticated;
        ScrollOrder.Modify();
    end;

    procedure RejectScroll(var ScrollOrder: Record "Scroll Order")
    begin
        ScrollOrder."Auth. Status" := ScrollOrder."Auth. Status"::Rejected;
        ScrollOrder."Order Status" := ScrollOrder."Order Status"::Rejected;
        ScrollOrder.Modify();
    end;

    local procedure ValidateSignature(SenderSignature: Text[250]; AuthenticationKey: Text[250]): Boolean
    begin
        if (SenderSignature = '') or (AuthenticationKey = '') then
            exit(false);

        exit(SenderSignature = AuthenticationKey);
    end;

    local procedure UpdateSenderStats(var ScrollSender: Record "Scroll Sender")
    begin
        ScrollSender."Total Scrolls Received" += 1;
        ScrollSender."Last Scroll Date" := Today();
        ScrollSender.Modify();
    end;
}
