using System.Windows;
using System.Windows.Input;
using BookStore.HelpModels;
using BookStore.Services;

namespace BookStore.Windows;

public partial class OrdersWindow : Window
{
    private readonly DataRepository _dataRepository = new();
    
    public OrdersWindow()
    {
        InitializeComponent();

        UserNameTextBlock.Text = CurrentUser.FullName;
        
        AddOrderButton.Visibility = CurrentUser.CanEditProducts ? Visibility.Visible : Visibility.Collapsed;
        DeleteOrderButton.Visibility = CurrentUser.CanEditProducts ? Visibility.Visible : Visibility.Collapsed;
    }

    private void BackButton_Click(object sender, RoutedEventArgs e)
    {
        this.Close();
    }

    private async void OrdersWindow_Loaded(object sender, RoutedEventArgs e)
    {
        await LoadOrdersAsync();
    }

    private async Task LoadOrdersAsync()
    {
        try
        {
            var orders = await _dataRepository.GetOrdersAsync();
            
            var displayOrders = orders
                .Select(o => new OrderDisplayItem(o))
                .ToList();
            
            OrdersListView.ItemsSource = displayOrders;
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Не удалось загрузить заказы: {ex.Message}", "Ошибка загрузки", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private async void AddOrderButton_Click(object sender, RoutedEventArgs e)
    {
        if (!CurrentUser.CanEditProducts)
            return;

        OrderEditWindow orderEditWindow = new()
        {
            Owner = this
        };
        
        if (orderEditWindow.ShowDialog() == true)
            await LoadOrdersAsync();
    }
    // Редактирование заказа
    private async void OrdersListView_MouseDoubleClick(object sender, MouseButtonEventArgs e)
    {
        if (!CurrentUser.CanEditProducts)
            return;

        if (OrdersListView.SelectedItem is not OrderDisplayItem orderDisplayItem)
            return;
        
        OrderEditWindow orderEditWindow = new(orderDisplayItem.Id)
        {
            Owner = this
        };
        
        if (orderEditWindow.ShowDialog() == true)
            await LoadOrdersAsync();
    }
    // Удаление заказа
    private async void DeleteOrderButton_Click(object sender, RoutedEventArgs e)
    {
        if (!CurrentUser.CanEditProducts)
            return;

        if (OrdersListView.SelectedItem is not OrderDisplayItem selectedOrder)
        {
            MessageBox.Show("Выберите заказ, который необходимо удалить.", "Удаление заказа", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        var result = MessageBox.Show($"Вы действительно хотите удалить заказ № {selectedOrder.IdForGet}?",
            "Подтверждение удаления", MessageBoxButton.YesNo, MessageBoxImage.Question);

        if (result == MessageBoxResult.Yes)
        {
            try
            {
                var deleted = await _dataRepository.DeleteOrderAsync(selectedOrder.Id);

                if (!deleted)
                {
                    MessageBox.Show("Не удалось найти заказ для удаления.","Удаление заказа", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }
                
                await LoadOrdersAsync();

                MessageBox.Show("Заказ успешно удалён.", "Удаление заказа", MessageBoxButton.OK, MessageBoxImage.Information);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Не удалось удалить заказ: {ex.Message}", "Ошибка удаления", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}