page 50100 "Meeting Room List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Meeting Room";
    Caption = 'Meeting Room List';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Room Code"; Rec."Room Code")
                {
                    ApplicationArea = All;
                }
                field("Room Name"; Rec."Room Name")
                {
                    ApplicationArea = All;
                }
                field(Location; Rec.Location)
                {
                    ApplicationArea = All;
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                }
                field(Facilities; Rec.Facilities)
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                }
                field("Total Confirmed Bookings"; Rec."Total Confirmed Bookings")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BookingMgt: Codeunit "Meeting Room Booking Mgt.";
    begin
        CurrPage.Editable(BookingMgt.IsAdminUser());
    end;
}
