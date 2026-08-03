using Microsoft.EntityFrameworkCore;
using WebApiProject.Models;

namespace WebApiProject.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public DbSet<Product> Products => Set<Product>();
    public DbSet<User> Users => Set<User>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Product>().HasData(
            new Product { Id = 1, Name = "Mechanical Keyboard", Category = "Accessories", Price = 1499.00m, Stock = 25 },
            new Product { Id = 2, Name = "Wireless Mouse", Category = "Accessories", Price = 599.00m, Stock = 50 },
            new Product { Id = 3, Name = "27-inch Monitor", Category = "Displays", Price = 8999.00m, Stock = 10 },
            new Product { Id = 4, Name = "USB-C Hub", Category = "Accessories", Price = 1299.00m, Stock = 40 },
            new Product { Id = 5, Name = "Laptop Stand", Category = "Furniture", Price = 899.00m, Stock = 30 }
        );

        // Seeded admin user — password is "Admin@123" (hashed with BCrypt at runtime via TokenService seed logic instead
        // would be ideal; kept simple here so it stays readable for a training project).
    }
}
