using WebApiProject.Models;

namespace WebApiProject.Repositories;

// Repository Pattern: abstracts data-access details away from the controller.
// The controller depends on this interface, not on EF Core directly —
// makes the controller easier to test and the data layer swappable.
public interface IProductRepository
{
    Task<(List<Product> Items, int TotalCount)> GetAllAsync(
        string? search, string? category, decimal? minPrice, decimal? maxPrice,
        string? sortBy, string? sortDir, int page, int pageSize);

    Task<Product?> GetByIdAsync(int id);
    Task<Product> CreateAsync(Product product);
    Task<bool> UpdateAsync(Product product);
    Task<bool> DeleteAsync(int id);
    Task<bool> ExistsAsync(int id);
}
