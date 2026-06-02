using Microsoft.EntityFrameworkCore;
using System.Windows;
using WpfApp4.Services;
using WpfApp4.ViewModels;

namespace WpfApp4.Windows;

public partial class OrdersWindow : Window
{
    private readonly string _role;

    public OrdersWindow(string role, string userName)
    {
        InitializeComponent();
        _role = role;
        RoleTextBlock.Text = $"Пользователь: {userName} | Роль: {role}";
        ConfigureUi();
        LoadOrders();
    }

    private bool CanManageOrders => _role == AppRoles.Admin;

    private void ConfigureUi()
    {
        AddOrderButton.Visibility = CanManageOrders ? Visibility.Visible : Visibility.Collapsed;
        EditOrderButton.Visibility = CanManageOrders ? Visibility.Visible : Visibility.Collapsed;
        DeleteOrderButton.Visibility = CanManageOrders ? Visibility.Visible : Visibility.Collapsed;
    }

    private void LoadOrders()
    {
        using var context = new Models.AppDbContext();
        var orders = context.Orders
            .AsNoTracking()
            .Include(x => x.PickupPointAddressNavigation)
            .OrderBy(x => x.Id)
            .Select(x => new OrderListItem
            {
                Id = x.Id,
                OrderLabel = $"Заказ № {x.Id}",
                Client = $"Клиент: {x.UserFio}",
                Articles = $"Товары: {x.Articles}",
                StartDay = x.StartDay,
                EndDay = x.EndDay,
                DatesText = $"Дата заказа: {x.StartDay} | Дата выдачи: {x.EndDay}",
                PickupPoint = $"Пункт выдачи: {x.PickupPointAddressNavigation.Index}, {x.PickupPointAddressNavigation.Address}",
                EndCode = x.EndCode,
                State = x.State
            })
            .ToList();

        OrdersListBox.ItemsSource = orders;
    }

    private int? GetSelectedOrderId()
    {
        return (OrdersListBox.SelectedItem as OrderListItem)?.Id;
    }

    private void AddOrderButton_Click(object sender, RoutedEventArgs e)
    {
        var window = new OrderEditWindow(null);
        window.Owner = this;
        if (window.ShowDialog() == true)
        {
            LoadOrders();
        }
    }

    private void EditOrderButton_Click(object sender, RoutedEventArgs e)
    {
        var orderId = GetSelectedOrderId();
        if (orderId is null)
        {
            MessageBox.Show("Выберите заказ.");
            return;
        }

        var window = new OrderEditWindow(orderId.Value);
        window.Owner = this;
        if (window.ShowDialog() == true)
        {
            LoadOrders();
        }
    }

    private void DeleteOrderButton_Click(object sender, RoutedEventArgs e)
    {
        var orderId = GetSelectedOrderId();
        if (orderId is null)
        {
            MessageBox.Show("Выберите заказ.");
            return;
        }

        var result = MessageBox.Show("Удалить заказ?", "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question);
        if (result != MessageBoxResult.Yes)
        {
            return;
        }

        using var context = new Models.AppDbContext();
        var order = context.Orders.FirstOrDefault(x => x.Id == orderId.Value);
        if (order is null)
        {
            MessageBox.Show("Заказ не найден.");
            return;
        }

        context.Orders.Remove(order);
        context.SaveChanges();
        LoadOrders();
    }

    private void ReportButton_Click(object sender, RoutedEventArgs e)
    {
        try
        {
            var path = TxtReportService.GenerateFullReport();
            MessageBox.Show($"TXT-отчет сохранен:\n{path}", "Отчет", MessageBoxButton.OK, MessageBoxImage.Information);
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Не удалось сформировать отчет:\n{ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private void CloseButton_Click(object sender, RoutedEventArgs e)
    {
        Close();
    }
}
