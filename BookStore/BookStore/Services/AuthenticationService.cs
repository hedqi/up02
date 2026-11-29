using BookStore.Models;
using Microsoft.EntityFrameworkCore;

namespace BookStore.Services;

public class AuthenticationService
{
    public async Task<User?> AuthenticateAsync(string login, string password)
    {
        await using HedqiUp02Context db = new();

        var user = await db.Users
            .Include(u => u.IdRoleNavigation)
            .FirstOrDefaultAsync(u => u.Login == login && u.Password == password);

        return user;
    }
}