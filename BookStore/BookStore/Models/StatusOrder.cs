using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class StatusOrder
{
    public string? Name { get; set; }

    public int Id { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
