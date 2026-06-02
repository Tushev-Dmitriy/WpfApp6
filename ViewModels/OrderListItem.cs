namespace WpfApp4.ViewModels;

public class OrderListItem
{
    public int Id { get; set; }
    public string OrderLabel { get; set; } = string.Empty;
    public string Client { get; set; } = string.Empty;
    public string Articles { get; set; } = string.Empty;
    public string StartDay { get; set; } = string.Empty;
    public string EndDay { get; set; } = string.Empty;
    public string DatesText { get; set; } = string.Empty;
    public string PickupPoint { get; set; } = string.Empty;
    public int EndCode { get; set; }
    public string State { get; set; } = string.Empty;
}
