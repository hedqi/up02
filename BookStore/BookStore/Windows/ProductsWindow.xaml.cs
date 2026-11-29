using System.ComponentModel;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Input;
using BookStore.HelpModels;
using BookStore.Services;

namespace BookStore.Windows;

/// <summary>
/// Interaction logic for MainWindow.xaml
/// </summary>
public partial class ProductsWindow : Window
{
    private readonly DataRepository _dataRepository = new();
    private ICollectionView? _productsView;
    
    public ProductsWindow()
    {
        InitializeComponent();
        
        UserNameTextBlock.Text = CurrentUser.FullName;
        
        // Отображение элементов в зависимости от роли пользователя
        FilterPanel.Visibility = CurrentUser.CanSearchProducts ? Visibility.Visible : Visibility.Collapsed;
        AddProductButton.Visibility = CurrentUser.CanEditProducts ? Visibility.Visible : Visibility.Collapsed;
        DeleteProductButton.Visibility = CurrentUser.CanEditProducts ? Visibility.Visible : Visibility.Collapsed;
        OrdersButton.Visibility = CurrentUser.CanViewOrders ? Visibility.Visible : Visibility.Collapsed;
    }

    private void LogoutButton_Click(object sender, RoutedEventArgs e)
    {
        CurrentUser.Logout();
        
        LoginWindow loginWindow = new();
        loginWindow.Show();
        
        this.Close();
    }

    private async void Window_Loaded(object sender, RoutedEventArgs e)
    {
        try
        {
            await LoadProductsAsync();
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Ошибка загрузки товаров: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private async Task LoadProductsAsync()
    {
        try
        {
            var products = await _dataRepository.GetProductAsync();
            
            var displayProducts = products
                .Select(p => new ProductDisplayItem(p))
                .ToList();
            
            ProductsListView.ItemsSource = displayProducts;
            
            _productsView = CollectionViewSource.GetDefaultView(ProductsListView.ItemsSource);

            _productsView.Filter = FilterProduct;
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Ошибка при загрузке товаров: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private bool FilterProduct(object item)
    {
        if (item is not ProductDisplayItem product)
            return false;

        var searchText = SearchTextBox.Text.Trim();
        
        // Содержится ли в поиске детали товара
        var matchesSearch =
            ContainsText(product.Article, searchText) ||
            ContainsText(product.CategoryName, searchText) ||
            ContainsText(product.ProductName, searchText) ||
            ContainsText(product.Description, searchText) ||
            ContainsText(product.ManufacturerName, searchText) ||
            ContainsText(product.SuppliersNames, searchText) ||
            ContainsText(product.UnitName, searchText) ||
            ContainsText(product.OriginalPriceText, searchText) ||
            ContainsText(product.FinalPriceText, searchText) ||
            ContainsText(product.DiscountText, searchText) ||
            ContainsText(product.QuantityText, searchText);
        
        if (!matchesSearch)
            return false;
        

        return DiscountFilterComboBox.SelectedIndex switch
        {
            1 => product.Discount is >= 0m and <= 12.99m,
            2 => product.Discount is >= 13m and <= 16.99m,
            3 => product.Discount >= 17m,
            _ => true
        };
    }
    
    private bool ContainsText(string? value, string searchText)
    {
        if (string.IsNullOrWhiteSpace(searchText))
            return true;

        return value != null &&
               value.Contains(searchText,
                   StringComparison.OrdinalIgnoreCase);
    }

    // Поиск выполняется при каждом изменении текста.
    private void SearchTextBox_TextChanged(object sender, TextChangedEventArgs e)
    {
        _productsView?.Refresh();
    }

    // Фильтрация выполняется сразу после выбора диапазона скидки.
    private void SortComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        ApplySorting();
    }

    private void DiscountFilterComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        _productsView?.Refresh();
    }

    private void ApplySorting()
    {
        if (_productsView is null) return;
        
        _productsView.SortDescriptions.Clear();

        switch (SortComboBox.SelectedIndex)
        {
            case 1:
                _productsView.SortDescriptions.Add(new SortDescription(nameof(ProductDisplayItem.Price), ListSortDirection.Ascending));
                break;
            case 2:
                _productsView.SortDescriptions.Add(new SortDescription(nameof(ProductDisplayItem.Price), ListSortDirection.Descending));
                break;
            case 3:
                _productsView.SortDescriptions.Add(new SortDescription(nameof(ProductDisplayItem.Quantity), ListSortDirection.Ascending));
                break;
            case 4:
                _productsView.SortDescriptions.Add(new SortDescription(nameof(ProductDisplayItem.Quantity), ListSortDirection.Descending));
                break;
        }
        
        _productsView.Refresh();
    }
    // Добавление товара.
    private async void AddProductButton_Click(object sender, RoutedEventArgs e)
    {
        try
        {
            if (!CurrentUser.CanEditProducts)
                return;
        
            ProductEditWindow editWindow = new()
            {
                Owner = this
            };
            
            if(editWindow.ShowDialog() == true)
                await LoadProductsAsync();
        }
        catch
        {
            MessageBox.Show("Ошибка добавления товара, повторите попытку", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }
    // Редактирование товара.
    private async void ProductsListView_MouseDoubleClick(object sender, MouseButtonEventArgs e)
    {
        try
        {
            if (!CurrentUser.CanEditProducts)
                return;

            if (ProductsListView.SelectedItem is not ProductDisplayItem selectedProduct)
                return;
        
            ProductEditWindow editWindow = new(selectedProduct.Id)
            {
                Owner = this
            };
            
            if (editWindow.ShowDialog() == true)
                await LoadProductsAsync();
        }
        catch
        {
            MessageBox.Show("Ошибка редактирования товара, повторите попытку", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private async void DeleteProductButton_Click(object sender, RoutedEventArgs e)
    {
        if (!CurrentUser.CanEditProducts)
            return;

        if (ProductsListView.SelectedItem is not ProductDisplayItem selectedProduct)
        {
            MessageBox.Show("Выберите товар, который необходимо удалить", "Удаление товара", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        var result = MessageBox.Show($"Вы действительно хотите удалить товар \"{selectedProduct.ProductName}\"?", 
            "Подтверждение удаления", 
            MessageBoxButton.YesNo, 
            MessageBoxImage.Question);

        if (result == MessageBoxResult.Yes)
        {
            try
            {
                var deleted = await _dataRepository.DeleteProductAsync(selectedProduct.Id);

                if (!deleted)
                {
                    MessageBox.Show("Невозможно удалить товар. Возможно, он уже используется в заказе.", "Удаление невозможно", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }
                
                await LoadProductsAsync();
                
                MessageBox.Show("Товар успешно удалён.", "Удаление товара", MessageBoxButton.OK, MessageBoxImage.Information);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Не удалось удалить товар: {ex.Message}","Ошибка удаления", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }

    private void OrdersButton_Click(object sender, RoutedEventArgs e)
    {
        if (!CurrentUser.CanViewOrders)
            return;

        OrdersWindow ordersWindow = new();
        ordersWindow.Owner = this;
        ordersWindow.ShowDialog();
    }
}