using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class Street
{
    public int? IdCity { get; set; }

    public string? Name { get; set; }

    public int Id { get; set; }

    public virtual City? IdCityNavigation { get; set; }

    public virtual ICollection<PickupPoint> PickupPoints { get; set; } = new List<PickupPoint>();
}
