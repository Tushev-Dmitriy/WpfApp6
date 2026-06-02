using System;
using System.Collections.Generic;

namespace WpfApp4.Models;

public partial class Product
{
    public string Article { get; set; } = null!;

    public string? Name { get; set; }

    public string? Unit { get; set; }

    public string? Price { get; set; }

    public string? Supplier { get; set; }

    public string? Manufacturer { get; set; }

    public string? Category { get; set; }

    public int? Discount { get; set; }

    public int? Quantity { get; set; }

    public string? Description { get; set; }

    public string? Photo { get; set; }
}
