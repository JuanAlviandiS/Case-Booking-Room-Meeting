permissionset 50100 "Meeting Room Admin"
{
    Assignable = true;
    Caption = 'Meeting Room - Admin / GA';

    Permissions =
        tabledata "Meeting Room" = RIMD,
        tabledata "Meeting Room Booking" = RIMD,
        table "Meeting Room" = X,
        table "Meeting Room Booking" = X,
        codeunit "Meeting Room Booking Mgt." = X,
        page "Meeting Room List" = X,
        page "Meeting Room Booking List" = X,
        page "Meeting Room Booking Card" = X;
}
