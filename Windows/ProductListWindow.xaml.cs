using Microsoft.EntityFrameworkCore;
using System.Globalization;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using WpfApp4.Models;
using WpfApp4.Services;
using WpfApp4.ViewModels;

namespace WpfApp4.Windows;

public partial class ProductListWindow : Window
{
    private readonly string _role;
    private readonly string _userName;
    private bool _isViewReady;
    private List<Product> _allProducts = [];

    public ProductListWindow(string role, string userName)
    {
        InitializeComponent();
        _isViewReady = true;
        _role = role;
        _userName = userName;
        ConfigureUiByRole();
        LoadProducts();
    }

    private bool CanUseAdvancedTools => _role is AppRoles.Manager or AppRoles.Admin;
    private bool CanManageProducts => _role == AppRoles.Admin;
    private bool CanWorkWithOrders => _role is AppRoles.Manager or AppRoles.Admin;

    private void ConfigureUiByRole()
    {
        UserInfoTextBlock.Text = $"Пользователь: {_userName} | Роль: {_role}";
        FilterBorder.Visibility = CanUseAdvancedTools ? Visibility.Visible : Visibility.Collapsed;
        AddProductButton.Visibility = CanManageProducts ? Visibility.Visible : Visibility.Collapsed;
        OrdersButton.Visibility = CanWorkWithOrders ? Visibility.Visible : Visibility.Collapsed;
    }

    private void LoadProducts()
    {
        using var context = new AppDbContext();
        _allProducts = context.Products.AsNoTracking().ToList();
        LoadCategories();
        ApplyFilters();
    }

    private void LoadCategories()
    {
        if (!CanUseAdvancedTools)
        {
            return;
        }

        var categories = _allProducts
            .Select(x => x.Category)
            .Where(x => !string.IsNullOrWhiteSpace(x))
            .Distinct()
            .OrderBy(x => x)
            .ToList();

        CategoryComboBox.Items.Clear();
        CategoryComboBox.Items.Add("Все категории");
        foreach (var category in categories)
        {
            CategoryComboBox.Items.Add(category);
        }

        CategoryComboBox.SelectedIndex = 0;
    }

    private void ApplyFilters()
    {
        if (!_isViewReady || ProductsItemsControl is null)
        {
            return;
        }

        IEnumerable<Product> query = _allProducts;

        if (CanUseAdvancedTools)
        {
            var search = SearchTextBox.Text.Trim().ToLower();
            if (!string.IsNullOrWhiteSpace(search))
            {
                query = query.Where(x =>
                    (x.Name ?? string.Empty).ToLower().Contains(search) ||
                    (x.Description ?? string.Empty).ToLower().Contains(search) ||
                    (x.Category ?? string.Empty).ToLower().Contains(search) ||
                    (x.Manufacturer ?? string.Empty).ToLower().Contains(search) ||
                    (x.Supplier ?? string.Empty).ToLower().Contains(search));
            }

            if (CategoryComboBox.SelectedItem is string category && category != "Все категории")
            {
                query = query.Where(x => x.Category == category);
            }

            var sortValue = (SortComboBox.SelectedItem as ComboBoxItem)?.Content?.ToString();
            query = sortValue switch
            {
                "Цена по возрастанию" => query.OrderBy(x => ParsePrice(x.Price)),
                "Цена по убыванию" => query.OrderByDescending(x => ParsePrice(x.Price)),
                _ => query.OrderBy(x => x.Name)
            };
        }
        else
        {
            query = query.OrderBy(x => x.Name);
        }

        var items = query.Select(MapProduct).ToList();
        ProductsItemsControl.ItemsSource = items;
        CountTextBlock.Text = $"Записей: {items.Count}";
    }

    private ProductListItem MapProduct(Product product)
    {
        var hasBigDiscount = (product.Discount ?? 0) > 12;
        return new ProductListItem
        {
            Article = product.Article,
            Header = $"{product.Category} | {product.Name}",
            Description = $"Описание товара: {product.Description}",
            Manufacturer = $"Производитель: {product.Manufacturer}",
            Supplier = $"Поставщик: {product.Supplier}",
            Price = $"Цена: {product.Price}",
            Unit = $"Единица измерения: {product.Unit}",
            Quantity = $"Количество на складе: {product.Quantity}",
            DiscountText = $"Действующая{Environment.NewLine}скидка{Environment.NewLine}{product.Discount}%",
            DiscountValue = product.Discount ?? 0,
            Category = product.Category ?? string.Empty,
            Photo = ImageHelper.GetProductImage(product.Photo),
            CardBackground = hasBigDiscount
                ? (Brush)Application.Current.FindResource("DiscountBrush")
                : (Brush)Application.Current.FindResource("PrimaryBackgroundBrush"),
            ProductButtonsVisibility = CanManageProducts ? Visibility.Visible : Visibility.Collapsed
        };
    }

    private static decimal ParsePrice(string? value)
    {
        var raw = (value ?? string.Empty).Replace(" ", string.Empty).Replace(",", ".");
        return decimal.TryParse(raw, NumberStyles.Any, CultureInfo.InvariantCulture, out var result)
            ? result
            : 0;
    }

    private void FiltersChanged(object sender, EventArgs e)
    {
        if (!_isViewReady)
        {
            return;
        }

        ApplyFilters();
    }

    private void RefreshButton_Click(object sender, RoutedEventArgs e)
    {
        LoadProducts();
    }

    private void OrdersButton_Click(object sender, RoutedEventArgs e)
    {
        var ordersWindow = new OrdersWindow(_role, _userName);
        ordersWindow.Owner = this;
        ordersWindow.ShowDialog();
    }

    private void AddProductButton_Click(object sender, RoutedEventArgs e)
    {
        var window = new ProductEditWindow(null);
        window.Owner = this;
        if (window.ShowDialog() == true)
        {
            LoadProducts();
        }
    }

    private void EditProductButton_Click(object sender, RoutedEventArgs e)
    {
        if (sender is Button button && button.Tag is string article)
        {
            var window = new ProductEditWindow(article);
            window.Owner = this;
            if (window.ShowDialog() == true)
            {
                LoadProducts();
            }
        }
    }

    private void DeleteProductButton_Click(object sender, RoutedEventArgs e)
    {
        if (sender is not Button button || button.Tag is not string article)
        {
            return;
        }

        var result = MessageBox.Show("Удалить товар?", "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question);
        if (result != MessageBoxResult.Yes)
        {
            return;
        }

        using var context = new AppDbContext();
        var product = context.Products.FirstOrDefault(x => x.Article == article);
        if (product is null)
        {
            MessageBox.Show("Товар не найден.");
            return;
        }

        context.Products.Remove(product);
        context.SaveChanges();
        LoadProducts();
    }

    private void ExitButton_Click(object sender, RoutedEventArgs e)
    {
        var loginWindow = new LoginWindow();
        loginWindow.Show();
        Close();
    }
}
