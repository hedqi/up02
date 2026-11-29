using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class Product
{
    public string? Article { get; set; }

    public string? Name { get; set; }

    public int? IdUnitofmeasurement { get; set; }

    public decimal? Price { get; set; }

    public int? IdManufacturer { get; set; }

    public int? IdCategory { get; set; }

    public decimal? Discount { get; set; }

    public int? QuantityInStock { get; set; }

    public string? Description { get; set; }

    public string? Image { get; set; }

    public int Id { get; set; }

    public virtual CategoriesProduct? IdCategoryNavigation { get; set; }

    public virtual Manufacturer? IdManufacturerNavigation { get; set; }

    public virtual UnitsOfMeasurement? IdUnitofmeasurementNavigation { get; set; }

    public virtual ICollection<ProductsInOrder> ProductsInOrders { get; set; } = new List<ProductsInOrder>();

    public virtual ICollection<Supplier> IdSuppliers { get; set; } = new List<Supplier>();
}
