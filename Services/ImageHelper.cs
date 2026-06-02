using System.IO;
using System.Windows.Media.Imaging;

namespace WpfApp4.Services;

public static class ImageHelper
{
    public static BitmapImage GetProductImage(string? photoFileName)
    {
        var fileName = string.IsNullOrWhiteSpace(photoFileName) ? "picture.png" : photoFileName;
        var folder = AppContext.BaseDirectory;
        var path = Path.Combine(folder, "Assets", "Products", fileName);

        if (!File.Exists(path) && Path.GetExtension(fileName).Equals(".jpg", StringComparison.OrdinalIgnoreCase))
        {
            var jpegPath = Path.Combine(folder, "Assets", "Products", Path.ChangeExtension(fileName, ".jpeg"));
            if (File.Exists(jpegPath))
            {
                path = jpegPath;
            }
        }

        if (!File.Exists(path))
        {
            path = Path.Combine(folder, "Assets", "Images", "picture.png");
        }

        var image = new BitmapImage();
        image.BeginInit();
        image.CacheOption = BitmapCacheOption.OnLoad;
        image.UriSource = new Uri(path, UriKind.Absolute);
        image.EndInit();
        return image;
    }
}
