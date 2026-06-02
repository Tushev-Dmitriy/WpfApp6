using Microsoft.EntityFrameworkCore;
using System.Windows;
using WpfApp4.Models;
using WpfApp4.Services;

namespace WpfApp4.Windows;

public partial class LoginWindow : Window
{
    public LoginWindow()
    {
        InitializeComponent();
    }

    private void LoginButton_Click(object sender, RoutedEventArgs e)
    {
        ErrorTextBlock.Visibility = Visibility.Collapsed;

        var login = LoginTextBox.Text.Trim();
        var password = PasswordTextBox.Password.Trim();

        if (string.IsNullOrWhiteSpace(login) || string.IsNullOrWhiteSpace(password))
        {
            ShowError("Введите логин и пароль.");
            return;
        }

        try
        {
            using var context = new AppDbContext();
            var user = context.Users.AsNoTracking()
                .FirstOrDefault(x => x.Login == login && x.Password == password);

            if (user is null)
            {
                ShowError("Пользователь не найден. Проверьте логин и пароль.");
                return;
            }

            OpenProducts(user.Role ?? AppRoles.Guest, user.Fio ?? login);
        }
        catch (Exception ex)
        {
            ShowError($"Ошибка подключения к базе данных: {ex.Message}");
        }
    }

    private void GuestButton_Click(object sender, RoutedEventArgs e)
    {
        OpenProducts(AppRoles.Guest, "Гость");
    }

    private void OpenProducts(string role, string fullName)
    {
        var window = new ProductListWindow(role, fullName);
        window.Show();
        Close();
    }

    private void ShowError(string message)
    {
        ErrorTextBlock.Text = message;
        ErrorTextBlock.Visibility = Visibility.Visible;
    }
}
