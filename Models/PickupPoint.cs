using System;
using System.Collections.Generic;

namespace WpfApp4.Models;

public partial class PickupPoint
{
    public int Index { get; set; }

    public string Address { get; set; } = null!;

    public int Id { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
