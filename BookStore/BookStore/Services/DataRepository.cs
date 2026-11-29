using BookStore.Models;
using Microsoft.EntityFrameworkCore;

namespace BookStore.Services;

public class DataRepository
{
    public async Task<List<Product>> GetProductAsync()
    {
        await using HedqiUp02Context db = new();

        var products = await db.Products
            .AsNoTracking()
            .Include(p => p.IdCategoryNavigation)
            .Include(p => p.IdManufacturerNavigation)
            .Include(p => p.IdUnitofmeasurementNavigation)
            .Include(p => p.IdSuppliers)
            .ToListAsync();
        
        return products;
    }

    public async Task<List<CategoriesProduct>> GetCategoriesProductAsync()
    {
        await using HedqiUp02Context db = new();

        var categories = await db.CategoriesProducts
            .AsNoTracking()
            .ToListAsync();
        
        return categories;
    }
    
    public async Task<List<Manufacturer>> GetManufacturersAsync()
    {
        await using HedqiUp02Context db = new();

        var manufacturers = await db.Manufacturers
            .AsNoTracking()
            .ToListAsync();
        
        return manufacturers;
    }
    public async Task<List<UnitsOfMeasurement>> GetUnitsOfMeasurementsAsync()
    {
        await using HedqiUp02Context db = new();

        var unitsOfMeasurements = await db.UnitsOfMeasurements
            .AsNoTracking()
            .ToListAsync();
        
        return unitsOfMeasurements;
    }
    public async Task<List<Supplier>> GetSuppliersAsync()
    {
        await using HedqiUp02Context db = new();

        var suppliers = await db.Suppliers
            .AsNoTracking()
            .ToListAsync();
        
        return suppliers;
    }
    public async Task<int?> GetMaxIdProductAsync()
    {
        await using HedqiUp02Context db = new();
        
        var maxId = db.Products
            .Max(p => p.Id);
        
        return maxId + 1;
    }
    public async Task<Product?> GetProductByIdAsync(int id)
    {
        await using HedqiUp02Context db = new();

        return await db.Products
            .AsNoTracking()
            .Include(p => p.IdSuppliers)
            .FirstOrDefaultAsync(p => p.Id == id);
    }
    public async Task<string?> SaveProductAsync(Product product, List<int> supplierIds, bool isNew)
    {
        await using HedqiUp02Context db = new();

        Product savedProduct;
        string? oldImage = null;

        if (isNew)
        {
            savedProduct = product;
            db.Products.Add(savedProduct);
        }
        else
        {
            savedProduct = await db.Products
                .Include(p => p.IdSuppliers)
                .FirstAsync(p => p.Id == product.Id);

            oldImage = savedProduct.Image;

            savedProduct.Article = product.Article;
            savedProduct.Name = product.Name;
            savedProduct.Description = product.Description;
            savedProduct.Price = product.Price;
            savedProduct.Discount = product.Discount;
            savedProduct.QuantityInStock = product.QuantityInStock;
            savedProduct.Image = product.Image;

            savedProduct.IdCategory = product.IdCategory;
            savedProduct.IdManufacturer = product.IdManufacturer;
            savedProduct.IdUnitofmeasurement = product.IdUnitofmeasurement;
        }

        var suppliers = await db.Suppliers
            .Where(s => supplierIds.Contains(s.Id))
            .ToListAsync();

        savedProduct.IdSuppliers.Clear();

        foreach (var supplier in suppliers)
            savedProduct.IdSuppliers.Add(supplier);

        await db.SaveChangesAsync();

        return oldImage;
    }

    public async Task<bool> DeleteProductAsync(int id)
    {
        await using HedqiUp02Context db = new();

        var isInOrder = await db.ProductsInOrders
            .AnyAsync(p => p.IdProduct == id);

        if (isInOrder)
            return false;

        var product = await db.Products
            .Include(p => p.IdSuppliers)
            .FirstOrDefaultAsync(p => p.Id == id);

        if (product == null)
            return false;

        // Сначала удаляем связи товара с поставщиками.
        product.IdSuppliers.Clear();
        
        await db.SaveChangesAsync();

        db.Products.Remove(product);

        await db.SaveChangesAsync();

        return true;
    }

    public async Task<List<Order>> GetOrdersAsync()
    {
        await using HedqiUp02Context db = new();

        return await db.Orders
            .AsNoTracking()
            .Include(o => o.IdStatusOrderNavigation)
            .Include(o => o.IdPickupPointNavigation)
            .ThenInclude(o => o!.IdStreetNavigation)
            .ThenInclude(o => o!.IdCityNavigation)
            .OrderBy(o => o.Id)
            .ToListAsync();
    }
    
    public async Task<List<StatusOrder>> GetStatusOrdersAsync()
    {
        await using HedqiUp02Context db = new();

        return await db.StatusOrders
            .AsNoTracking()
            .OrderBy(s => s.Name)
            .ToListAsync();
    }

    public async Task<List<PickupPoint>> GetPickupPointsAsync()
    {
        await using HedqiUp02Context db = new();

        return await db.PickupPoints
            .AsNoTracking()
            .Include(p => p.IdStreetNavigation)
            .ThenInclude(s => s!.IdCityNavigation)
            .OrderBy(p => p.Id)
            .ToListAsync();
    }

    public async Task<Order?> GetOrderByIdAsync(int id)
    {
        await using HedqiUp02Context db = new();

        return await db.Orders
            .AsNoTracking()
            .FirstOrDefaultAsync(o => o.Id == id);
    }

    public async Task SaveOrderAsync(Order order, bool isNew)
    {
        await using HedqiUp02Context db = new();

        if (isNew)
        {
            db.Orders.Add(order);
        }
        else
        {
            var existingOrder = await db.Orders
                .FirstOrDefaultAsync(o => o.Id == order.Id);

            if (existingOrder == null)
                throw new InvalidOperationException("Заказ не найден.");

            existingOrder.IdForGet = order.IdForGet;
            existingOrder.IdStatusOrder = order.IdStatusOrder;
            existingOrder.IdPickupPoint = order.IdPickupPoint;
            existingOrder.DateOrder = order.DateOrder;
            existingOrder.DateDelivery = order.DateDelivery;
        }

        await db.SaveChangesAsync();
    }

    public async Task<bool> DeleteOrderAsync(int id)
    {
        await using HedqiUp02Context db = new();

        var order = await db.Orders
            .Include(o => o.ProductsInOrders)
            .FirstOrDefaultAsync(o => o.Id == id);

        if (order is null)
            return false;
        
        // Удаляем состав заказа, но не сами товары.
        db.ProductsInOrders.RemoveRange(order.ProductsInOrders);
        
        // Удаляем заказ.
        db.Orders.Remove(order);

        await db.SaveChangesAsync();

        return true;
    }
}