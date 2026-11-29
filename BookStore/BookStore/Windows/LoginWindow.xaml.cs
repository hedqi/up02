using System.Windows;
using BookStore.HelpModels;
using BookStore.Services;

namespace BookStore.Windows;

public partial class LoginWindow : Window
{
    private readonly AuthenticationService _authenticationService = new();
    
    public LoginWindow()
    {
        InitializeComponent();

        LoginTextBox.Text = "94d5ous@gmail.com";
        PasswordInput.Password = "uzWC67";
    }

    private async void LoginButton_Click(object sender, RoutedEventArgs e)
    {
        try
        {
            var login = LoginTextBox.Text.Trim();
            var password = PasswordInput.Password;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                MessageBox.Show("Введите логин и пароль.", "Авторизация", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }
            
            var user = await _authenticationService.AuthenticateAsync(login, password);

            if (user == null)
            {
                MessageBox.Show("Неверный логин или пароль", "Ошибка авторизации", MessageBoxButton.OK, MessageBoxImage.Error);
                return;
            }
            
            CurrentUser.User = user;

            ProductsWindow productsWindow = new();
            productsWindow.Show();

            this.Close();
        }
        catch (Exception ex)
        {
            MessageBox.Show($"Ошибка авторизации: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private void GuestButton_Click(object sender, RoutedEventArgs e)
    {
        CurrentUser.Logout();
        
        ProductsWindow productsWindow = new();
        productsWindow.Show();
        
        this.Close();
    }
}