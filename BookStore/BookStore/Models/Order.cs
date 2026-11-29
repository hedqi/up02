using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class Order
{
    public DateOnly? DateOrder { get; set; }

    public DateOnly? DateDelivery { get; set; }

    public int? IdPickupPoint { get; set; }

    public int? IdUser { get; set; }

    public int? IdForGet { get; set; }

    public int? IdStatusOrder { get; set; }

    public int Id { get; set; }

    public virtual PickupPoint? IdPickupPointNavigation { get; set; }

    public virtual StatusOrder? IdStatusOrderNavigation { get; set; }

    public virtual User? IdUserNavigation { get; set; }

    public virtual ICollection<ProductsInOrder> ProductsInOrders { get; set; } = new List<ProductsInOrder>();
}
