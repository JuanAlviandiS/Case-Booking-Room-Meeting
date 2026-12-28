permissionset 50101 "Meeting Room User"
{
    Assignable = true;
    Caption = 'Meeting Room - Employee / User';

    Permissions =
        tabledata "Meeting Room" = R,
        tabledata "Meeting Room Booking" = RIMD,
        table "Meeting Room" = X,
        table "Meeting Room Booking" = X,
        codeunit "Meeting Room Booking Mgt." = X,
        page "Meeting Room List" = X,
        page "Meeting Room Booking List" = X,
        page "Meeting Room Booking Card" = X;
}
