using Asp.Versioning;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using WebApiProject.DTOs;
using WebApiProject.Models;
using WebApiProject.Repositories;

namespace WebApiProject.Controllers;

// Demonstrates: Controllers/Actions, HTTP Methods, Route/Query Params,
// Model Binding, Dependency Injection, Repository Pattern, DTOs,
// Pagination/Filtering/Sorting, API Versioning, Authorization
[ApiController]
[ApiVersion("1.0")]
[Route("api/v{version:apiVersion}/[controller]")]
public class ProductsController : ControllerBase
{
    private readonly IProductRepository _repository;
    private readonly ILogger<ProductsController> _logger;

    // Dependency Injection: repository + logger injected by the DI container,
    // not created directly — makes this controller unit-testable.
    public ProductsController(IProductRepository repository, ILogger<ProductsController> logger)
    {
        _repository = repository;
        _logger = logger;
    }

    // GET /api/v1/products?search=&category=&minPrice=&maxPrice=&sortBy=&sortDir=&page=&pageSize=
    [HttpGet]
    [AllowAnonymous]
    public async Task<ActionResult<PagedResult<ProductDto>>> GetProducts(
        [FromQuery] string? search,
        [FromQuery] string? category,
        [FromQuery] decimal? minPrice,
        [FromQuery] decimal? maxPrice,
        [FromQuery] string? sortBy,
        [FromQuery] string? sortDir,
        [FromQuery] int page = 1,
        [FromQuery] int pageSize = 10)
    {
        var (items, totalCount) = await _repository.GetAllAsync(
            search, category, minPrice, maxPrice, sortBy, sortDir, page, pageSize);

        var dtos = items.Select(MapToDto).ToList();

        return Ok(new PagedResult<ProductDto>
        {
            Items = dtos,
            TotalCount = totalCount,
            Page = page,
            PageSize = pageSize
        });
    }

    // GET /api/v1/products/5
    [HttpGet("{id:int}")]
    [AllowAnonymous]
    public async Task<ActionResult<ProductDto>> GetProduct(int id)
    {
        var product = await _repository.GetByIdAsync(id);
        if (product == null)
            throw new NotFoundException($"Product with id {id} was not found");

        return Ok(MapToDto(product));
    }

    // POST /api/v1/products — requires a valid JWT (Authorization: Bearer <token>)
    [HttpPost]
    [Authorize]
    public async Task<ActionResult<ProductDto>> CreateProduct(CreateProductDto dto)
    {
        if (!ModelState.IsValid) return BadRequest(ModelState);

        var product = new Product
        {
            Name = dto.Name,
            Category = dto.Category,
            Price = dto.Price,
            Stock = dto.Stock
        };

        var created = await _repository.CreateAsync(product);
        _logger.LogInformation("Product {Id} created by {User}", created.Id, User.Identity?.Name);

        return CreatedAtAction(nameof(GetProduct), new { id = created.Id, version = "1.0" }, MapToDto(created));
    }

    // PUT /api/v1/products/5
    [HttpPut("{id:int}")]
    [Authorize]
    public async Task<IActionResult> UpdateProduct(int id, UpdateProductDto dto)
    {
        if (!ModelState.IsValid) return BadRequest(ModelState);

        if (!await _repository.ExistsAsync(id))
            throw new NotFoundException($"Product with id {id} was not found");

        var product = new Product
        {
            Id = id,
            Name = dto.Name,
            Category = dto.Category,
            Price = dto.Price,
            Stock = dto.Stock
        };

        await _repository.UpdateAsync(product);
        return NoContent();
    }

    // DELETE /api/v1/products/5 — Admin only, demonstrates role-based authorization
    [HttpDelete("{id:int}")]
    [Authorize(Roles = "Admin")]
    public async Task<IActionResult> DeleteProduct(int id)
    {
        var deleted = await _repository.DeleteAsync(id);
        if (!deleted)
            throw new NotFoundException($"Product with id {id} was not found");

        return NoContent();
    }

    private static ProductDto MapToDto(Product p) => new()
    {
        Id = p.Id,
        Name = p.Name,
        Category = p.Category,
        Price = p.Price,
        Stock = p.Stock
    };
}
