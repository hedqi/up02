using BookStore.Models;

namespace BookStore.HelpModels;

public static class CurrentUser
{
    public static User? User { get; set; }
    public static bool IsGuest => User == null;
    public static bool IsAdmin => User?.IdRole == 1;
    public static bool IsManager => User?.IdRole == 2;
    public static bool IsUser => User?.IdRole == 3;
    
    // Права на поиск и фильтрацию товаров
    public static bool CanSearchProducts => IsAdmin || IsManager;
    // Права на добавление и редактирование товаров
    public static bool CanEditProducts => IsAdmin;
    public static bool CanViewOrders => IsAdmin || IsManager;
    public static bool CanEditOrders => IsAdmin;

    public static string FullName => User == null ? "Гость" : $"{User.Surname} {User.Name} {User.Patronymic}".Trim();
    
    public static void Logout()
    {
        User = null;
    }
}