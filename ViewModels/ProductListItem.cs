using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;

namespace WpfApp4.ViewModels;

public class ProductListItem
{
    public string Article { get; set; } = string.Empty;
    public string Header { get; set; } = string.Empty;
    public string Description { get; set; } = string.Empty;
    public string Manufacturer { get; set; } = string.Empty;
    public string Supplier { get; set; } = string.Empty;
    public string Price { get; set; } = string.Empty;
    public string Unit { get; set; } = string.Empty;
    public string Quantity { get; set; } = string.Empty;
    public string DiscountText { get; set; } = string.Empty;
    public int DiscountValue { get; set; }
    public string Category { get; set; } = string.Empty;
    public BitmapImage? Photo { get; set; }
    public Brush CardBackground { get; set; } = Brushes.White;
    public Visibility ProductButtonsVisibility { get; set; } = Visibility.Collapsed;
}
