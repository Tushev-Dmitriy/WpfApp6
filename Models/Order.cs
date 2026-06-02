using System;
using System.Collections.Generic;

namespace WpfApp4.Models;

public partial class Order
{
    public int Id { get; set; }

    public string Articles { get; set; } = null!;

    public string StartDay { get; set; } = null!;

    public string EndDay { get; set; } = null!;

    public int PickupPointAddress { get; set; }

    public string UserFio { get; set; } = null!;

    public int EndCode { get; set; }

    public string State { get; set; } = null!;

    public virtual PickupPoint PickupPointAddressNavigation { get; set; } = null!;
}
