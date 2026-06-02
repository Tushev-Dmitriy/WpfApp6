using System.Windows;
using WpfApp4.Models;
using WpfApp4.Services;

namespace WpfApp4.Windows;

public partial class ProductEditWindow : Window
{
    private readonly string? _article;

    public ProductEditWindow(string? article)
    {
        InitializeComponent();
        _article = article;
        TitleTextBlock.Text = article is null ? "Добавление товара" : "Редактирование товара";
        LoadData();
    }

    private void LoadData()
    {
        if (_article is null)
        {
            ProductImage.Source = ImageHelper.GetProductImage(null);
            return;
        }

        using var context = new AppDbContext();
        var product = context.Products.FirstOrDefault(x => x.Article == _article);
        if (product is null)
        {
            MessageBox.Show("Товар не найден.");
            DialogResult = false;
            Close();
            return;
        }

        ArticleTextBox.Text = product.Article;
        ArticleTextBox.IsEnabled = false;
        NameTextBox.Text = product.Name;
        CategoryTextBox.Text = product.Category;
        DescriptionTextBox.Text = product.Description;
        ManufacturerTextBox.Text = product.Manufacturer;
        SupplierTextBox.Text = product.Supplier;
        PriceTextBox.Text = product.Price;
        UnitTextBox.Text = product.Unit;
        QuantityTextBox.Text = product.Quantity?.ToString();
        DiscountTextBox.Text = product.Discount?.ToString();
        PhotoTextBox.Text = product.Photo;
        ProductImage.Source = ImageHelper.GetProductImage(product.Photo);
    }

    private void SaveButton_Click(object sender, RoutedEventArgs e)
    {
        var article = ArticleTextBox.Text.Trim();
        var name = NameTextBox.Text.Trim();

        if (string.IsNullOrWhiteSpace(article) || string.IsNullOrWhiteSpace(name))
        {
            MessageBox.Show("Заполните хотя бы артикул и наименование.");
            return;
        }

        using var context = new AppDbContext();
        Product product;

        if (_article is null)
        {
            if (context.Products.Any(x => x.Article == article))
            {
                MessageBox.Show("Товар с таким артикулом уже существует.");
                return;
            }

            product = new Product
            {
                Article = article
            };
            context.Products.Add(product);
        }
        else
        {
            product = context.Products.First(x => x.Article == _article);
        }

        product.Name = name;
        product.Category = CategoryTextBox.Text.Trim();
        product.Description = DescriptionTextBox.Text.Trim();
        product.Manufacturer = ManufacturerTextBox.Text.Trim();
        product.Supplier = SupplierTextBox.Text.Trim();
        product.Price = PriceTextBox.Text.Trim();
        product.Unit = UnitTextBox.Text.Trim();
        product.Photo = PhotoTextBox.Text.Trim();
        product.Quantity = int.TryParse(QuantityTextBox.Text.Trim(), out var quantity) ? quantity : 0;
        product.Discount = int.TryParse(DiscountTextBox.Text.Trim(), out var discount) ? discount : 0;

        context.SaveChanges();
        DialogResult = true;
        Close();
    }

    private void CancelButton_Click(object sender, RoutedEventArgs e)
    {
        DialogResult = false;
        Close();
    }

    private void PhotoTextBox_TextChanged(object sender, System.Windows.Controls.TextChangedEventArgs e)
    {
        ProductImage.Source = ImageHelper.GetProductImage(PhotoTextBox.Text.Trim());
    }
}
