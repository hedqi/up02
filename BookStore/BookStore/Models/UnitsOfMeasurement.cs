using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class UnitsOfMeasurement
{
    public string? Name { get; set; }

    public int Id { get; set; }

    public virtual ICollection<Product> Products { get; set; } = new List<Product>();
}
