using System.Windows;
using BookStore.HelpModels;
using BookStore.Models;
using BookStore.Services;

namespace BookStore.Windows;

public partial class OrderEditWindow : Window
{
    private readonly DataRepository _dataRepository = new();
    private readonly int? _orderId;
    
    public OrderEditWindow(int? orderId = null)
    {
        InitializeComponent();
        
        _orderId = orderId;
        
        Title = _orderId.HasValue ? "Редактирование заказа" : "Добавление заказа";
        WindowTitleTextBlock.Text = _orderId.HasValue ? "Редактирование заказа" : "Добавление заказа";
    }

    private void BackButton_Click(object sender, RoutedEventArgs e)
    {
        DialogResult = false;
    }

    private async void SaveButton_Click(object sender, RoutedEventArgs e)
    {
        if (!CurrentUser.CanEditOrders)
            return;

        if (!int.TryParse(IdForGetTextBox.Text.Trim(), out int article) || article <= 0)
        {
            MessageBox.Show("Введите корректный артикул заказа.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        if (StatusComboBox.SelectedValue == null)
        {
            MessageBox.Show("Выберите статус заказа.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        if (PickupPointComboBox.SelectedValue == null)
        {
            MessageBox.Show("Выберите пункт выдачи.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        if (!DateOrderPicker.SelectedDate.HasValue)
        {
            MessageBox.Show("Укажите дату заказа.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        if (!DateDeliveryPicker.SelectedDate.HasValue)
        {
            MessageBox.Show("Укажите дату выдачи.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        var dateOrder = DateOnly.FromDateTime(DateOrderPicker.SelectedDate.Value);
        var dateDelivery = DateOnly.FromDateTime(DateDeliveryPicker.SelectedDate.Value);

        if (dateDelivery < dateOrder)
        {
            MessageBox.Show("Дата выдачи не может быть раньше даты заказа.", "Проверка данных", MessageBoxButton.OK, MessageBoxImage.Warning);
            return;
        }

        try
        {
            Order order = new()
            {
                IdForGet = article,
                IdStatusOrder = (int)StatusComboBox.SelectedValue,
                IdPickupPoint = (int)PickupPointComboBox.SelectedValue,
                DateOrder = dateOrder,
                DateDelivery = dateDelivery
            };

            if (_orderId.HasValue)
                order.Id = _orderId.Value;

            await _dataRepository.SaveOrderAsync( order, !_orderId.HasValue);

            MessageBox.Show("Заказ успешно сохранён.", "Сохранение", MessageBoxButton.OK, MessageBoxImage.Information);
            DialogResult = true;
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Не удалось сохранить заказ: {ex.Message}", "Ошибка сохранения", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private async void OrderEditWindow_Loaded(object sender, RoutedEventArgs e)
    {
        await LoadDataAsync();
    }

    private async Task LoadDataAsync()
    {
        try
        {
            var statuses = await _dataRepository.GetStatusOrdersAsync();

            StatusComboBox.ItemsSource = statuses;

            var pickupPoints = await _dataRepository.GetPickupPointsAsync();

            PickupPointComboBox.ItemsSource = pickupPoints
                .Select(p => new PickupPointDisplayItem(p))
                .ToList();

            if (_orderId.HasValue)
            {
                await LoadOrderAsync();
            }
            else
            {
                DateOrderPicker.SelectedDate = DateTime.Today;
            }
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Ошибка загрузки данных: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            this.Close();
        }
    }
    
    private async Task LoadOrderAsync()
    {
        var order = await _dataRepository.GetOrderByIdAsync(_orderId!.Value);

        if (order == null)
        {
            MessageBox.Show("Заказ не найден.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            Close();
            return;
        }

        IdForGetTextBox.Text = order.IdForGet?.ToString() ?? "";
        StatusComboBox.SelectedValue = order.IdStatusOrder;
        PickupPointComboBox.SelectedValue = order.IdPickupPoint;
        DateOrderPicker.SelectedDate = order.DateOrder.HasValue ? order.DateOrder.Value.ToDateTime(TimeOnly.MinValue) : null;
        DateDeliveryPicker.SelectedDate = order.DateDelivery.HasValue ? order.DateDelivery.Value.ToDateTime(TimeOnly.MinValue) : null;
    }
}