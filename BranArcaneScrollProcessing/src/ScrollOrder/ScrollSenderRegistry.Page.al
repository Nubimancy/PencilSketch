namespace Nubimancy.ArcaneScroll.ScrollOrder;

page 51008 "Scroll Sender Registry"
{
    Caption = 'Scroll Sender Registry';
    PageType = List;
    AboutTitle = 'About Scroll Sender Registry';
    AboutText = 'Manage registered scroll senders with authentication keys, linked customers, realm information, and scroll reception statistics for secure order processing.';
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Scroll Sender";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the scroll sender.';
                }
                field(Realm; Rec.Realm)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the realm.';
                }
                field("Authentication Key"; Rec."Authentication Key")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the authentication key.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the linked customer.';
                }
                field(Enabled; Rec.Enabled)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the sender is active.';
                }
                field("Total Scrolls Received"; Rec."Total Scrolls Received")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies total scrolls received.';
                }
                field("Last Scroll Date"; Rec."Last Scroll Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the last scroll.';
                }
            }
        }
    }
}
