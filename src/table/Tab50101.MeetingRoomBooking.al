table 50101 "Meeting Room Booking"
{
    Caption = 'Meeting Room Booking';
    DataClassification = CustomerContent;
    LookupPageId = "Meeting Room Booking List";
    DrillDownPageId = "Meeting Room Booking List";

    fields
    {
        field(1; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
            NotBlank = true;
        }
        field(2; "Room Code"; Code[20])
        {
            Caption = 'Room Code';
            TableRelation = "Meeting Room"."Room Code";

            trigger OnValidate()
            var
                MeetingRoom: Record "Meeting Room";
            begin
                if Rec."Room Code" = '' then begin
                    Rec."Room Name" := '';
                    exit;
                end;

                MeetingRoom.Get(Rec."Room Code");
                if not MeetingRoom.Active then
                    Error('Ruang meeting %1 (%2) sedang tidak aktif.', MeetingRoom."Room Code", MeetingRoom."Room Name");

                Rec."Room Name" := MeetingRoom."Room Name";
            end;
        }
        field(3; "Room Name"; Text[100])
        {
            Caption = 'Room Name';
            Editable = false;
        }
        field(4; "Requested By"; Code[50])
        {
            Caption = 'Requested By';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;
        }
        field(5; "Booking Date"; Date)
        {
            Caption = 'Booking Date';
        }
        field(6; "Start Time"; Time)
        {
            Caption = 'Start Time';
        }
        field(7; "End Time"; Time)
        {
            Caption = 'End Time';
        }
        field(8; "Participant Count"; Integer)
        {
            Caption = 'Participant Count';
            MinValue = 1;
        }
        field(9; Purpose; Text[250])
        {
            Caption = 'Purpose';
        }
        field(10; Status; Enum "Booking Status")
        {
            Caption = 'Status';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Booking No.")
        {
            Clustered = true;
        }
        key(ConflictCheck; "Room Code", "Booking Date", Status)
        {
        }
    }

    trigger OnInsert()
    begin
        Rec.Status := Rec.Status::Draft;
        Rec."Requested By" := CopyStr(UserId(), 1, MaxStrLen(Rec."Requested By"));
    end;

    trigger OnModify()
    var
        BookingMgt: Codeunit "Meeting Room Booking Mgt.";
    begin
        BookingMgt.CheckBookingOwnership(Rec);
    end;

    trigger OnDelete()
    var
        BookingMgt: Codeunit "Meeting Room Booking Mgt.";
    begin
        if Rec.Status = Rec.Status::Confirmed then
            Error('Booking %1 berstatus Confirmed dan tidak dapat dihapus langsung. Gunakan aksi Cancel terlebih dahulu.', Rec."Booking No.");
        if Rec.Status = Rec.Status::Completed then
            Error('Booking %1 berstatus Completed dan tidak dapat dihapus.', Rec."Booking No.");

        BookingMgt.CheckBookingOwnership(Rec);
    end;
}
