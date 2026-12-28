codeunit 50100 "Meeting Room Booking Mgt."
{
    procedure IsAdminUser(): Boolean
    var
        MeetingRoom: Record "Meeting Room";
    begin
        exit(MeetingRoom.WritePermission());
    end;

    procedure CheckBookingOwnership(Booking: Record "Meeting Room Booking")
    var
        CurrentUser: Code[50];
    begin
        if IsAdminUser() then
            exit;

        CurrentUser := CopyStr(UserId(), 1, MaxStrLen(CurrentUser));
        if (Booking."Requested By" <> '') and (Booking."Requested By" <> CurrentUser) then
            Error('Akses ditolak: Anda hanya dapat mengelola booking milik Anda sendiri (Requested By: %1).', Booking."Requested By");
    end;

    procedure CheckRoomActive(Booking: Record "Meeting Room Booking")
    var
        MeetingRoom: Record "Meeting Room";
    begin
        if Booking."Room Code" = '' then
            Error('Room Code harus diisi terlebih dahulu.');

        MeetingRoom.Get(Booking."Room Code");
        if not MeetingRoom.Active then
            Error('Ruang meeting %1 (%2) tidak aktif dan tidak dapat di-booking.', MeetingRoom."Room Code", MeetingRoom."Room Name");
    end;

    procedure CheckTimeValidity(Booking: Record "Meeting Room Booking")
    begin
        if Booking."Booking Date" = 0D then
            Error('Booking Date harus diisi.');
        if Booking."Booking Date" < Today() then
            Error('Booking Date (%1) tidak boleh di masa lalu.', Booking."Booking Date");
        if Booking."Start Time" = 0T then
            Error('Start Time harus diisi.');
        if Booking."End Time" = 0T then
            Error('End Time harus diisi.');
        if Booking."End Time" <= Booking."Start Time" then
            Error('End Time (%1) harus lebih besar dari Start Time (%2).', Booking."End Time", Booking."Start Time");
    end;

    procedure CheckRoomCapacity(Booking: Record "Meeting Room Booking")
    var
        MeetingRoom: Record "Meeting Room";
    begin
        if Booking."Participant Count" <= 0 then
            Error('Participant Count harus lebih besar dari 0.');

        MeetingRoom.Get(Booking."Room Code");
        if Booking."Participant Count" > MeetingRoom.Capacity then
            Error('Jumlah peserta (%1) melebihi kapasitas ruangan %2 (%3 orang).', Booking."Participant Count", MeetingRoom."Room Name", MeetingRoom.Capacity);
    end;

    procedure CheckScheduleConflict(Booking: Record "Meeting Room Booking")
    var
        ExistingBooking: Record "Meeting Room Booking";
    begin
        ExistingBooking.SetRange("Room Code", Booking."Room Code");
        ExistingBooking.SetRange("Booking Date", Booking."Booking Date");
        ExistingBooking.SetRange(Status, ExistingBooking.Status::Confirmed);
        ExistingBooking.SetFilter("Booking No.", '<>%1', Booking."Booking No.");
        ExistingBooking.SetFilter("Start Time", '<%1', Booking."End Time");
        ExistingBooking.SetFilter("End Time", '>%1', Booking."Start Time");

        if ExistingBooking.FindFirst() then
            Error(
                'Jadwal bentrok dengan booking %1 (%2 - %3) pada tanggal %4 di ruangan %5.',
                ExistingBooking."Booking No.",
                ExistingBooking."Start Time",
                ExistingBooking."End Time",
                ExistingBooking."Booking Date",
                ExistingBooking."Room Code"
            );
    end;

    procedure ConfirmBooking(var Booking: Record "Meeting Room Booking")
    begin
        CheckBookingOwnership(Booking);

        if Booking.Status <> Booking.Status::Draft then
            Error('Hanya booking dengan status Draft yang dapat dikonfirmasi.');

        if not Confirm('Apakah Anda yakin ingin mengkonfirmasi booking %1?', false, Booking."Booking No.") then
            exit;

        CheckRoomActive(Booking);
        CheckTimeValidity(Booking);
        CheckRoomCapacity(Booking);
        CheckScheduleConflict(Booking);

        Booking.Status := Booking.Status::Confirmed;
        Booking.Modify(true);

        Message('Booking %1 berhasil dikonfirmasi. Jadwal ruangan telah dikunci.', Booking."Booking No.");
    end;

    procedure CancelBooking(var Booking: Record "Meeting Room Booking")
    begin
        CheckBookingOwnership(Booking);

        if not (Booking.Status in [Booking.Status::Draft, Booking.Status::Confirmed]) then
            Error('Booking dengan status %1 tidak dapat dibatalkan.', Booking.Status);

        if not Confirm('Apakah Anda yakin ingin membatalkan booking %1?', false, Booking."Booking No.") then
            exit;

        Booking.Status := Booking.Status::Cancelled;
        Booking.Modify(true);

        Message('Booking %1 telah dibatalkan. Slot ruangan kembali tersedia.', Booking."Booking No.");
    end;

    procedure CompleteBooking(var Booking: Record "Meeting Room Booking")
    begin
        if not IsAdminUser() then
            Error('Hanya Admin / GA yang dapat menyelesaikan booking (Complete).');

        if Booking.Status <> Booking.Status::Confirmed then
            Error('Hanya booking dengan status Confirmed yang dapat diselesaikan.');

        if not Confirm('Tandai booking %1 sebagai selesai (Completed)?', false, Booking."Booking No.") then
            exit;

        Booking.Status := Booking.Status::Completed;
        Booking.Modify(true);

        Message('Booking %1 telah ditandai Completed.', Booking."Booking No.");
    end;
}
