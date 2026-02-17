using Baker.WebApi.Context;
using Baker.WebApi.Entities;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace Baker.WebApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ChefController : ControllerBase
    {
        private readonly Context.BakerContext _context;

        public ChefController(BakerContext context)
        {
            _context = context;
        }
        [HttpGet]
        public IActionResult ChefList()
        {
            var value = _context.Chefs.ToList();
            return Ok(value);

        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var chef = _context.Chefs.Find(id);
            if (chef == null)
            {
                return NotFound("Şef bulunamadı.");
            }
            return Ok(chef);
        }


        [HttpPost]
        public IActionResult Create(Chef chef)
        {
            _context.Chefs.Add(chef);
            _context.SaveChanges();
            return Ok("Şef ekleme işlemi başarıyla gerçekleşti.");
        }

        [HttpPut]
        public IActionResult Update(Chef chef)
        {
            var existingChef = _context.Chefs.Find(chef.ChefId);
            if (existingChef == null)
            {
                return NotFound("Şef bulunamadı.");
            }
            existingChef.Name = chef.Name;
            existingChef.Title = chef.Title;
            existingChef.ImageUrl = chef.ImageUrl;
            _context.SaveChanges();
            return Ok("Şef güncelleme işlemi başarıyla gerçekleşti.");
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var chef = _context.Chefs.Find(id);
            if (chef == null)
            {
                return NotFound("Şef bulunamadı.");
            }
            _context.Chefs.Remove(chef);
            _context.SaveChanges();
            return Ok("Şef silme işlemi başarıyla gerçekleşti.");
        }

        [HttpGet("count-chef")]
        public IActionResult GetChefCount()
        {
            var chefCount = _context.Chefs.Count();
            return Ok(chefCount);
        }
    };
}
