using System.Windows;
using WpfApp4.Models;

namespace WpfApp4.Windows;

public partial class OrderEditWindow : Window
{
    private readonly int? _orderId;

    public OrderEditWindow(int? orderId)
    {
        InitializeComponent();
        _orderId = orderId;
        TitleTextBlock.Text = orderId is null ? "Добавление заказа" : "Редактирование заказа";
        LoadPickupPoints();
        LoadOrder();
    }

    private void LoadPickupPoints()
    {
        using var context = new AppDbContext();
        var pickupPoints = context.PickupPoints
            .OrderBy(x => x.Id)
            .Select(x => new PickupPointItem
            {
                Id = x.Id,
                DisplayText = $"{x.Index}, {x.Address}"
            })
            .ToList();

        PickupPointComboBox.ItemsSource = pickupPoints;
    }

    private void LoadOrder()
    {
        if (_orderId is null)
        {
            return;
        }

        using var context = new AppDbContext();
        var order = context.Orders.FirstOrDefault(x => x.Id == _orderId);
        if (order is null)
        {
            MessageBox.Show("Заказ не найден.");
            DialogResult = false;
            Close();
            return;
        }

        IdTextBox.Text = order.Id.ToString();
        IdTextBox.IsEnabled = false;
        ClientTextBox.Text = order.UserFio;
        ArticlesTextBox.Text = order.Articles;
        StartDayTextBox.Text = order.StartDay;
        EndDayTextBox.Text = order.EndDay;
        PickupPointComboBox.SelectedValue = order.PickupPointAddress;
        EndCodeTextBox.Text = order.EndCode.ToString();
        StateTextBox.Text = order.State;
    }

    private void SaveButton_Click(object sender, RoutedEventArgs e)
    {
        if (!int.TryParse(IdTextBox.Text.Trim(), out var orderId))
        {
            MessageBox.Show("Введите корректный ID заказа.");
            return;
        }

        if (PickupPointComboBox.SelectedValue is not int pickupPointId)
        {
            MessageBox.Show("Выберите пункт выдачи.");
            return;
        }

        using var context = new AppDbContext();
        Order order;

        if (_orderId is null)
        {
            if (context.Orders.Any(x => x.Id == orderId))
            {
                MessageBox.Show("Заказ с таким ID уже существует.");
                return;
            }

            order = new Order
            {
                Id = orderId
            };
            context.Orders.Add(order);
        }
        else
        {
            order = context.Orders.First(x => x.Id == _orderId.Value);
        }

        order.UserFio = ClientTextBox.Text.Trim();
        order.Articles = ArticlesTextBox.Text.Trim();
        order.StartDay = StartDayTextBox.Text.Trim();
        order.EndDay = EndDayTextBox.Text.Trim();
        order.PickupPointAddress = pickupPointId;
        order.EndCode = int.TryParse(EndCodeTextBox.Text.Trim(), out var endCode) ? endCode : 0;
        order.State = StateTextBox.Text.Trim();

        context.SaveChanges();
        DialogResult = true;
        Close();
    }

    private void CancelButton_Click(object sender, RoutedEventArgs e)
    {
        DialogResult = false;
        Close();
    }

    private sealed class PickupPointItem
    {
        public int Id { get; set; }
        public string DisplayText { get; set; } = string.Empty;
    }
}
