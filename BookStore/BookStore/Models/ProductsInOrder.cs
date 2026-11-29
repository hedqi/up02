using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class ProductsInOrder
{
    public int IdOrder { get; set; }

    public int IdProduct { get; set; }

    public int? Quantity { get; set; }

    public virtual Order IdOrderNavigation { get; set; } = null!;

    public virtual Product IdProductNavigation { get; set; } = null!;
}
