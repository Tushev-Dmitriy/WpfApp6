using Microsoft.EntityFrameworkCore;
using System.IO;
using System.Text;
using WpfApp4.Models;

namespace WpfApp4.Services;

public static class TxtReportService
{
    public static string GenerateFullReport()
    {
        using var context = new AppDbContext();

        var products = context.Products.AsNoTracking().OrderBy(x => x.Name).ToList();
        var orders = context.Orders.AsNoTracking()
            .Include(x => x.PickupPointAddressNavigation)
            .OrderBy(x => x.Id)
            .ToList();
        var users = context.Users.AsNoTracking().OrderBy(x => x.Role).ThenBy(x => x.Fio).ToList();
        var pickupPoints = context.PickupPoints.AsNoTracking().OrderBy(x => x.Id).ToList();

        var root = ProjectPathHelper.GetProjectRoot();
        var reportsDir = Path.Combine(root, "Reports");
        Directory.CreateDirectory(reportsDir);

        var filePath = Path.Combine(reportsDir, $"report_{DateTime.Now:yyyyMMdd_HHmmss}.txt");
        var lowStockProducts = products.Where(x => (x.Quantity ?? 0) <= 5).ToList();
        var discountedProducts = products.Where(x => (x.Discount ?? 0) > 12).ToList();

        var builder = new StringBuilder();
        builder.AppendLine("ОТЧЕТ ПО БАЗЕ ДАННЫХ STROYMATERIALS");
        builder.AppendLine($"Дата формирования: {DateTime.Now:dd.MM.yyyy HH:mm:ss}");
        builder.AppendLine();
        builder.AppendLine("1. СВОДНАЯ ИНФОРМАЦИЯ");
        builder.AppendLine($"Товаров: {products.Count}");
        builder.AppendLine($"Заказов: {orders.Count}");
        builder.AppendLine($"Пользователей: {users.Count}");
        builder.AppendLine($"Пунктов выдачи: {pickupPoints.Count}");
        builder.AppendLine();

        builder.AppendLine("2. ТОВАРЫ СО СКИДКОЙ БОЛЕЕ 12%");
        if (discountedProducts.Count == 0)
        {
            builder.AppendLine("Нет товаров со скидкой более 12%.");
        }
        else
        {
            foreach (var product in discountedProducts)
            {
                builder.AppendLine($"{product.Article} | {product.Name} | Скидка: {product.Discount}% | Цена: {product.Price}");
            }
        }
        builder.AppendLine();

        builder.AppendLine("3. ТОВАРЫ С МАЛЫМ ОСТАТКОМ");
        if (lowStockProducts.Count == 0)
        {
            builder.AppendLine("Нет товаров с остатком 5 и менее.");
        }
        else
        {
            foreach (var product in lowStockProducts)
            {
                builder.AppendLine($"{product.Article} | {product.Name} | Остаток: {product.Quantity}");
            }
        }
        builder.AppendLine();

        builder.AppendLine("4. СПИСОК ЗАКАЗОВ");
        foreach (var order in orders)
        {
            builder.AppendLine($"Заказ № {order.Id}");
            builder.AppendLine($"Клиент: {order.UserFio}");
            builder.AppendLine($"Товары: {order.Articles}");
            builder.AppendLine($"Дата заказа: {order.StartDay}");
            builder.AppendLine($"Дата выдачи: {order.EndDay}");
            builder.AppendLine($"Пункт выдачи: {order.PickupPointAddressNavigation.Index}, {order.PickupPointAddressNavigation.Address}");
            builder.AppendLine($"Код получения: {order.EndCode}");
            builder.AppendLine($"Статус: {order.State}");
            builder.AppendLine(new string('-', 80));
        }
        builder.AppendLine();

        builder.AppendLine("5. СПИСОК ТОВАРОВ");
        foreach (var product in products)
        {
            builder.AppendLine($"{product.Article} | {product.Category} | {product.Name} | Цена: {product.Price} | Остаток: {product.Quantity} | Скидка: {product.Discount}%");
        }
        builder.AppendLine();

        builder.AppendLine("6. ПОЛЬЗОВАТЕЛИ");
        foreach (var user in users)
        {
            builder.AppendLine($"{user.Role} | {user.Fio} | {user.Login}");
        }
        builder.AppendLine();

        builder.AppendLine("7. ПУНКТЫ ВЫДАЧИ");
        foreach (var point in pickupPoints)
        {
            builder.AppendLine($"{point.Id} | {point.Index}, {point.Address}");
        }

        File.WriteAllText(filePath, builder.ToString(), Encoding.UTF8);
        return filePath;
    }
}
