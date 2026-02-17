using Baker.WebApi.Context;
using Baker.WebApi.Dto;
using Baker.WebApi.Entities;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Baker.WebApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductController : ControllerBase
    {
        private readonly BakerContext _context;

        public ProductController(BakerContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult ProductList()
        {
            var value = _context.Products.ToList();
            return Ok(value);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var product = _context.Products.Find(id);
            if (product == null)
            {
                return NotFound("Ürün bulunamadı.");
            }
            return Ok(product);
        }

        [HttpGet("with-category")]
        public IActionResult GetProductWithCategory()
        {
            var productsWithCategory = _context.Products
                .Include(p => p.Category).Select(p => new ProductWithCategoryDto
                {
                    ProductId = p.ProductId,
                    Name = p.Name,
                    Price = p.Price,
                    ImageUrl = p.ImageUrl,
                    CategoryName = p.Category.CategoryName
                })
                .ToList();
            return Ok(productsWithCategory);
        }

        [HttpGet("count-product")]
        public IActionResult GetProductCount()
        {
            var productCount = _context.Products.Count();
            return Ok(productCount);
        }

        [HttpPost]
        public IActionResult Create(Product product)
        {
            _context.Products.Add(product);
            _context.SaveChanges();
            return Ok("Ürün ekleme işlemi başarıyla gerçekleşti.");
        }

        [HttpPut]
        public IActionResult Update(Product product)
        {
            var existingProduct = _context.Products.Find(product.ProductId);
            if (existingProduct == null)
            {
                return NotFound("Ürün bulunamadı.");
            }
            existingProduct.Name = product.Name;
            existingProduct.Price = product.Price;
            existingProduct.ImageUrl = product.ImageUrl;
            existingProduct.CategoryId = product.CategoryId;
            _context.SaveChanges();
            return Ok("Ürün güncelleme işlemi başarıyla gerçekleşti.");
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var product = _context.Products.Find(id);
            if (product == null)
            {
                return NotFound("Ürün bulunamadı.");
            }
            _context.Products.Remove(product);
            _context.SaveChanges();
            return Ok("Ürün silme işlemi başarıyla gerçekleşti.");
        }
    }
}
