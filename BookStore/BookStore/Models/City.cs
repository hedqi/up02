using System;
using System.Collections.Generic;

namespace BookStore.Models;

public partial class City
{
    public string? Name { get; set; }

    public int Id { get; set; }

    public virtual ICollection<Street> Streets { get; set; } = new List<Street>();
}
