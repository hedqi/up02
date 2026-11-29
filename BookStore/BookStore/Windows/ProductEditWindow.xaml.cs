using System.Globalization;
using System.IO;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using BookStore.Models;
using BookStore.Services;
using Microsoft.Win32;

namespace BookStore.Windows;

public partial class ProductEditWindow : Window
{
    private readonly DataRepository _dataRepository = new();
    
    private readonly int? _productId;
    
    private int? _newProductId;

    private string? _currentImage;
    private string? _selectedImage;
    
    public ProductEditWindow(int? productId = null)
    {
        InitializeComponent();
        
        _productId = productId;
    }

    // Загрузка справочников.
    private async Task LoadDataAsync()
    {
        CategoryComboBox.ItemsSource = await _dataRepository.GetCategoriesProductAsync();
        ManufacturerComboBox.ItemsSource = await _dataRepository.GetManufacturersAsync();
        UnitComboBox.ItemsSource = await _dataRepository.GetUnitsOfMeasurementsAsync();
        SuppliersListBox.ItemsSource = await _dataRepository.GetSuppliersAsync();
    }
    
    // Подготовка формы для нового товара.
    private async Task LoadNewProductAsync()
    {
        Title = "Добавление товара";

        _newProductId = await _dataRepository.GetMaxIdProductAsync();

        ProductIdTextBox.Text = _newProductId.ToString() ?? "";

        SetImagePreview(null);
    }

    // Заполнение формы данными существующего товара.
    private async Task LoadProductAsync()
    {
        Title = "Редактирование товара";

        IdPanel.Visibility = Visibility.Visible;

        var product = await _dataRepository.GetProductByIdAsync(_productId!.Value);

        if (product == null)
        {
            MessageBox.Show("Товар не найден.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            Close();
            
            return;
        }

        ProductIdTextBox.Text = product.Id.ToString();

        ArticleTextBox.Text = product.Article ?? "";
        NameTextBox.Text = product.Name ?? "";
        DescriptionTextBox.Text = product.Description ?? "";

        CategoryComboBox.SelectedValue = product.IdCategory;
        ManufacturerComboBox.SelectedValue = product.IdManufacturer;
        UnitComboBox.SelectedValue = product.IdUnitofmeasurement;

        PriceTextBox.Text = product.Price?.ToString(CultureInfo.CurrentCulture) ?? "";

        QuantityTextBox.Text = product.QuantityInStock?.ToString() ?? "";

        DiscountTextBox.Text = product.Discount?.ToString(CultureInfo.CurrentCulture) ?? "";

        // Отмечаем всех поставщиков, связанных с товаром.
        foreach (Supplier supplier in SuppliersListBox.Items)
        {
            if (product.IdSuppliers.Any(s => s.Id == supplier.Id))
                SuppliersListBox.SelectedItems.Add(supplier);
        }

        _currentImage = product.Image;

        SetImagePreview(_currentImage);
    }
    
    // Отображение фотографии или заглушки.
    private void SetImagePreview(string? image)
    {
        try
        {
            string? imagePath = null;

            if (!string.IsNullOrWhiteSpace(image))
            {
                // Если передан полный путь (например, при выборе нового фото)
                if (Path.IsPathRooted(image) && File.Exists(image))
                {
                    imagePath = image;
                }
                else
                {
                    // Если из БД пришло только название файла
                    var fileName = Path.GetFileName(image);
                    
                    var path = Path.GetFullPath(Path.Combine(AppDomain.CurrentDomain.BaseDirectory, @"..\..\..\Resources\Images", fileName));

                    if (File.Exists(path))
                        imagePath = path;
                }
            }

            if (imagePath != null)
            {
                BitmapImage bitmap = new();
                bitmap.BeginInit();
                bitmap.CacheOption = BitmapCacheOption.OnLoad;
                bitmap.UriSource = new Uri(imagePath, UriKind.Absolute);
                bitmap.EndInit();

                ProductImagePreview.Source = bitmap;
                ImageNameTextBlock.Text = Path.GetFileName(imagePath);
            }
            else
            {
                ProductImagePreview.Source = new BitmapImage(new Uri("pack://application:,,,/Resources/Image/picture.png"));

                ImageNameTextBlock.Text = "Изображение отсутствует";
            }
        }
        catch
        {
            ProductImagePreview.Source = null;
        }

        ImageNameTextBlock.Text = "Изображение отсутствует";
    }

    private async void Window_Loaded(object sender, RoutedEventArgs e)
    {
        try
        {
            await LoadDataAsync();

            if (_productId.HasValue)
                await LoadProductAsync();
            else
                await LoadNewProductAsync();
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Не удалось загрузить данные.\n\n{ex.Message}","Ошибка", MessageBoxButton.OK,MessageBoxImage.Error);

            this.Close();
        }
    }

    // Сохранение товара.
    private async void SaveButton_Click(object sender, RoutedEventArgs e)
    {
        if (string.IsNullOrWhiteSpace(NameTextBox.Text))
        {
            MessageBox.Show("Введите наименование товара.");
            return;
        }

        if (CategoryComboBox.SelectedValue == null || ManufacturerComboBox.SelectedValue == null || UnitComboBox.SelectedValue == null)
        {
            MessageBox.Show(
                "Выберите категорию, производителя и единицу измерения.");

            return;
        }

        if (!decimal.TryParse(PriceTextBox.Text, out var price) || price < 0)
        {
            MessageBox.Show("Введите корректную неотрицательную цену.");
            return;
        }

        if (!int.TryParse(QuantityTextBox.Text, out var quantity) || quantity < 0)
        {
            MessageBox.Show("Количество должно быть целым неотрицательным числом.");
            return;
        }

        if (!decimal.TryParse(DiscountTextBox.Text, out var discount) || discount < 0 || discount > 100)
        {
            MessageBox.Show("Скидка должна находиться в диапазоне от 0 до 100%.");
            return;
        }

        var supplierIds = SuppliersListBox.SelectedItems
            .Cast<Supplier>()
            .Select(s => s.Id)
            .ToList();

        if (supplierIds.Count == 0)
        {
            MessageBox.Show("Выберите хотя бы одного поставщика.");
            return;
        }

        string? newImagePath = null;
        var isSaved = false;

        try
        {
            Product product = new()
            {
                Id = (int)(_productId ?? _newProductId)!,

                Article = ArticleTextBox.Text.Trim(),
                Name = NameTextBox.Text.Trim(),
                Description = DescriptionTextBox.Text.Trim(),

                IdCategory = (int)CategoryComboBox.SelectedValue,
                IdManufacturer = (int)ManufacturerComboBox.SelectedValue,
                IdUnitofmeasurement = (int)UnitComboBox.SelectedValue,

                Price = price,
                QuantityInStock = quantity,
                Discount = discount,

                Image = _currentImage
            };

            if (_selectedImage != null)
            {
                newImagePath = SaveProductImage(_selectedImage);
                product.Image = newImagePath;
            }

            var oldImage = await _dataRepository.SaveProductAsync( product, supplierIds, !_productId.HasValue);

            isSaved = true;

            // Старую фотографию удаляем только после успешного сохранения.
            if (_selectedImage != null)
            {
                if (!DeleteProductImage(oldImage))
                {
                    MessageBox.Show("Товар сохранён, но старое изображение не удалось удалить.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
                }
            }

            MessageBox.Show("Данные товара успешно сохранены.", "Сохранение", MessageBoxButton.OK, MessageBoxImage.Information);
            DialogResult = true;
        }
        catch (Exception ex)
        {
            // Если сохранение в БД не удалось, удаляем созданный файл.
            if (!isSaved)
                DeleteProductImage(newImagePath);

            MessageBox.Show($"Не удалось сохранить товар.\n\n{ex.Message}", "Ошибка сохранения", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    // Выбор фотографии
    private void ChooseImageButton_Click(object sender, RoutedEventArgs e)
    {
        OpenFileDialog dialog = new()
        {
            Filter = "Изображения|*.jpg;*.jpeg;*.png;*.bmp",
            Title = "Выбор фотографии товара"
        };

        if (dialog.ShowDialog() != true)
            return;

        try
        {
            _selectedImage = dialog.FileName;

            ImageNameTextBlock.Text = Path.GetFileName(_selectedImage);

            BitmapImage image = new();

            image.BeginInit();
            image.UriSource = new Uri(_selectedImage);
            image.CacheOption = BitmapCacheOption.OnLoad;
            image.EndInit();

            ProductImagePreview.Source = image;
        }
        catch (Exception ex)
        {
            _selectedImage = null;

            MessageBox.Show($"Не удалось открыть изображение.\n\n{ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }
    
    // Сохранение изображения с ограничением 300 × 200 пикселей.
    private string SaveProductImage(string sourcePath)
    {
        var folder = Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, @"..\..\..\Resources\Images"));

        Directory.CreateDirectory(folder);

        BitmapImage source = new();

        source.BeginInit();
        source.UriSource = new Uri(sourcePath);
        source.CacheOption = BitmapCacheOption.OnLoad;
        source.EndInit();

        var scale = Math.Min(1, Math.Min(300.0 / source.PixelWidth, 200.0 / source.PixelHeight));

        BitmapSource resized = source;

        if (scale < 1)
        {
            resized = new TransformedBitmap(source, new ScaleTransform(scale, scale));
        }

        var fileName = $"{Guid.NewGuid()}.jpg";

        var fullPath = Path.Combine(folder, fileName);

        JpegBitmapEncoder encoder = new()
        {
            QualityLevel = 90
        };

        encoder.Frames.Add(BitmapFrame.Create(resized));

        using FileStream stream = new(fullPath, FileMode.Create);

        encoder.Save(stream);

        return fileName;
    }

    // Удаление старого изображения из папки приложения.
    private bool DeleteProductImage(string? imagePath)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(imagePath))
                return true;

            var normalizedPath = imagePath.Replace('\\', '/');

            if (!normalizedPath.StartsWith("Images/", StringComparison.OrdinalIgnoreCase))
                return true;

            var basePath = AppDomain.CurrentDomain.BaseDirectory;
            var imagesFolder = Path.GetFullPath( Path.Combine(basePath, "Images"));
            var fullPath = Path.GetFullPath( Path.Combine(basePath, normalizedPath));

            if (!fullPath.StartsWith(imagesFolder + Path.DirectorySeparatorChar, StringComparison.OrdinalIgnoreCase))
                return false;

            if (File.Exists(fullPath))
                File.Delete(fullPath);

            return true;
        }
        catch
        {
            return false;
        }
    }

    private void BackButton_Click(object sender, RoutedEventArgs e)
    {
        DialogResult = false;
    }
}