using System.IO;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using BookStore.Models;

namespace BookStore.HelpModels;

public class ProductDisplayItem
{
    public int Id { get; set; }
    public string CategoryName { get; set; }
    public string ProductName { get; set; }
    public string Description { get; set; }
    public string ManufacturerName { get; set; }
    public string SuppliersNames { get; set; }
    public string UnitName { get; set; }
    public string QuantityText { get; set; }
    public string DiscountText { get; set; }

    public string OriginalPriceText { get; set; }
    public string FinalPriceText { get; set; }
    public string? Image { get; set; }
    
    public string Article { get; set; }
    public decimal Price { get; set; }
    public int Quantity { get; set; }
    public decimal? Discount { get; set; }
    
    public ImageSource DisplayImage
    {
        get
        {
            if (string.IsNullOrWhiteSpace(Image))
                return GetPlaceholder();

            var imagesFolder = Path.GetFullPath( Path.Combine( AppContext.BaseDirectory, @"..\..\..\Resources\Images"));

            var fileName = Path.GetFileName(Image);
            var imagePath = Path.Combine(imagesFolder, fileName);

            if (!File.Exists(imagePath))
                return GetPlaceholder();

            BitmapImage bitmap = new();

            bitmap.BeginInit();
            bitmap.CacheOption = BitmapCacheOption.OnLoad;
            bitmap.UriSource = new Uri(imagePath, UriKind.Absolute);
            bitmap.EndInit();

            return bitmap;
        }
    }

    private ImageSource GetPlaceholder()
    {
        return new BitmapImage(new Uri("pack://application:,,,/Images/picture.png"));
    }
    public Brush RowBackground { get; set; }

    public ProductDisplayItem(Product product)
    {
        Id = product.Id;
        Article = product.Article ?? "";
        Price = product.Price ?? 0;
        Quantity = product.QuantityInStock ?? 0;
        Discount = product.Discount ?? 0m;
        
        CategoryName = product.IdCategoryNavigation?.Name ?? "Без категории";
        ProductName = product.Name ?? "Без названия";
        Description = product.Description ?? "Описание отсутствует";
        ManufacturerName = product.IdManufacturerNavigation?.Name ?? "Не указан";
        SuppliersNames = string.Join(", ", product.IdSuppliers.Select(s => s.Name));
        
        if (string.IsNullOrEmpty(SuppliersNames))
            SuppliersNames = "Не указан";
        
        UnitName = product.IdUnitofmeasurementNavigation?.Name ?? "Не указана";

        var quantity = Quantity;
        var discount = Discount;
        
        QuantityText = quantity.ToString();
        DiscountText = $"{discount}%";

        var price = Price;

        if (discount > 0)
        {
            OriginalPriceText = $"{price:N2} руб.";
            FinalPriceText = $"{price * (100 - discount) / 100:N2} руб.";
        }
        else
        {
            OriginalPriceText = "";
            FinalPriceText = $"{price:N2} руб.";
        }
        
        if (quantity <= 0)
            RowBackground = Brushes.LightGray;
        else if (discount > 25)
            RowBackground = new SolidColorBrush(Color.FromRgb(35,225,239));
        else
            RowBackground = Brushes.White;

        Image = product.Image;
    }
}