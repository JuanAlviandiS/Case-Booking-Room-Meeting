page 50102 "Meeting Room Booking Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Meeting Room Booking";
    Caption = 'Meeting Room Booking Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field("Room Code"; Rec."Room Code")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field("Room Name"; Rec."Room Name")
                {
                    ApplicationArea = All;
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
            group(Schedule)
            {
                Caption = 'Schedule & Participants';

                field("Booking Date"; Rec."Booking Date")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field("Participant Count"; Rec."Participant Count")
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                    Editable = IsDraftEditable;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ConfirmBooking)
            {
                ApplicationArea = All;
                Caption = 'Confirm Booking';
                ToolTip = 'Validasi jadwal dan kapasitas lalu konfirmasi booking.';
                Image = Approve;
                Enabled = CanConfirmBooking;

                trigger OnAction()
                var
                    BookingMgt: Codeunit "Meeting Room Booking Mgt.";
                begin
                    BookingMgt.ConfirmBooking(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CancelBooking)
            {
                ApplicationArea = All;
                Caption = 'Cancel Booking';
                ToolTip = 'Batalkan booking agar slot ruangan tersedia kembali.';
                Image = Cancel;
                Enabled = CanCancelBooking;

                trigger OnAction()
                var
                    BookingMgt: Codeunit "Meeting Room Booking Mgt.";
                begin
                    BookingMgt.CancelBooking(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(CompleteBooking)
            {
                ApplicationArea = All;
                Caption = 'Complete Booking';
                ToolTip = 'Tandai meeting sudah selesai dilaksanakan (khusus Admin / GA).';
                Image = Completed;
                Enabled = CanCompleteBooking;

                trigger OnAction()
                var
                    BookingMgt: Codeunit "Meeting Room Booking Mgt.";
                begin
                    BookingMgt.CompleteBooking(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Booking Actions';

                actionref(ConfirmBooking_Promoted; ConfirmBooking)
                {
                }
                actionref(CancelBooking_Promoted; CancelBooking)
                {
                }
                actionref(CompleteBooking_Promoted; CompleteBooking)
                {
                }
            }
        }
    }

    var
        IsAdmin: Boolean;
        IsDraftEditable: Boolean;
        CanConfirmBooking: Boolean;
        CanCancelBooking: Boolean;
        CanCompleteBooking: Boolean;

    trigger OnOpenPage()
    begin
        UpdateControlStates();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        UpdateControlStates();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControlStates();
    end;

    local procedure UpdateControlStates()
    var
        BookingMgt: Codeunit "Meeting Room Booking Mgt.";
        CurrentUser: Code[50];
        IsOwner: Boolean;
    begin
        IsAdmin := BookingMgt.IsAdminUser();
        CurrentUser := CopyStr(UserId(), 1, MaxStrLen(CurrentUser));
        IsOwner := (Rec."Requested By" = '') or (Rec."Requested By" = CurrentUser);

        IsDraftEditable := (Rec.Status = Rec.Status::Draft) and (IsAdmin or IsOwner);
        CanConfirmBooking := (Rec.Status = Rec.Status::Draft) and (IsAdmin or IsOwner);
        CanCancelBooking := (Rec.Status in [Rec.Status::Draft, Rec.Status::Confirmed]) and (IsAdmin or IsOwner);
        CanCompleteBooking := (Rec.Status = Rec.Status::Confirmed) and IsAdmin;
    end;
}
