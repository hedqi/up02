using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class Supplier
{
    public string? Name { get; set; }

    public int Id { get; set; }

    public virtual ICollection<Product> IdProducts { get; set; } = new List<Product>();
}
