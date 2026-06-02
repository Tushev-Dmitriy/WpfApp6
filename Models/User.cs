using System;
using System.Collections.Generic;

namespace WpfApp4.Models;

public partial class User
{
    public string? Role { get; set; }

    public string? Fio { get; set; }

    public string? Login { get; set; }

    public string? Password { get; set; }

    public int Id { get; set; }
}
