using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class PickupPoint
{
    public int? PostalCode { get; set; }

    public int? IdStreet { get; set; }

    public int? HouseNumber { get; set; }

    public int Id { get; set; }

    public virtual Street? IdStreetNavigation { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
