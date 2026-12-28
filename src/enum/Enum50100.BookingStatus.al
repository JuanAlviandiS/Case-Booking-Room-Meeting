enum 50100 "Booking Status"
{
    Extensible = true;
    Caption = 'Booking Status';

    value(0; Draft)
    {
        Caption = 'Draft';
    }
    value(1; Confirmed)
    {
        Caption = 'Confirmed';
    }
    value(2; Cancelled)
    {
        Caption = 'Cancelled';
    }
    value(3; Completed)
    {
        Caption = 'Completed';
    }
}
