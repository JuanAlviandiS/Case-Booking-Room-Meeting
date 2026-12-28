table 50100 "Meeting Room"
{
    Caption = 'Meeting Room';
    DataClassification = CustomerContent;
    LookupPageId = "Meeting Room List";
    DrillDownPageId = "Meeting Room List";

    fields
    {
        field(1; "Room Code"; Code[20])
        {
            Caption = 'Room Code';
            NotBlank = true;
        }
        field(2; "Room Name"; Text[100])
        {
            Caption = 'Room Name';
        }
        field(3; Location; Text[100])
        {
            Caption = 'Location';
        }
        field(4; Capacity; Integer)
        {
            Caption = 'Capacity';
            MinValue = 1;

            trigger OnValidate()
            begin
                if Rec.Capacity <= 0 then
                    Error('Kapasitas ruangan harus lebih besar dari 0.');
            end;
        }
        field(5; Facilities; Text[250])
        {
            Caption = 'Facilities';
        }
        field(6; Active; Boolean)
        {
            Caption = 'Active';
            InitValue = true;
        }
        field(7; "Total Confirmed Bookings"; Integer)
        {
            Caption = 'Total Confirmed Bookings';
            FieldClass = FlowField;
            CalcFormula = count("Meeting Room Booking" where("Room Code" = field("Room Code"), Status = const(Confirmed)));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Room Code")
        {
            Clustered = true;
        }
    }
}
