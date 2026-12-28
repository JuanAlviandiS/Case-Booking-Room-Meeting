page 50101 "Meeting Room Booking List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Meeting Room Booking";
    CardPageId = "Meeting Room Booking Card";
    Caption = 'Meeting Room Booking List';
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Booking No."; Rec."Booking No.")
                {
                    ApplicationArea = All;
                }
                field("Room Code"; Rec."Room Code")
                {
                    ApplicationArea = All;
                }
                field("Room Name"; Rec."Room Name")
                {
                    ApplicationArea = All;
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                }
                field("Booking Date"; Rec."Booking Date")
                {
                    ApplicationArea = All;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                }
                field("Participant Count"; Rec."Participant Count")
                {
                    ApplicationArea = All;
                }
                field(Purpose; Rec.Purpose)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    StyleExpr = StatusStyleText;
                }
            }
        }
    }

    var
        StatusStyleText: Text;

    trigger OnAfterGetRecord()
    begin
        case Rec.Status of
            Rec.Status::Confirmed,
            Rec.Status::Completed:
                StatusStyleText := 'Favorable';
            Rec.Status::Cancelled:
                StatusStyleText := 'Unfavorable';
            else
                StatusStyleText := 'Standard';
        end;
    end;
}
