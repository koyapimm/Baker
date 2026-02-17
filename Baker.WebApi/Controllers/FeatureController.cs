using Baker.WebApi.Context;
using Baker.WebApi.Entities;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;

namespace Baker.WebApi.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class FeatureController : ControllerBase
    {
        private readonly BakerContext _context;

        public FeatureController(BakerContext context)
        {
            _context = context;
        }

        [HttpGet]
        public IActionResult FeatureList()
        {
            var value = _context.Features.ToList();
            return Ok(value);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var feature = _context.Features.Find(id);
            if (feature == null)
            {
                return NotFound("Özellik bulunamadı.");
            }
            return Ok(feature);
        }

        [HttpPost]
        public IActionResult Create(Feature feature)
        {
            _context.Features.Add(feature);
            _context.SaveChanges();
            return Ok("Özellik ekleme işlemi başarıyla gerçekleşti.");
        }

        [HttpPut]
        public IActionResult Update(Feature feature)
        {
            var existingFeature = _context.Features.Find(feature.FeatureId);
            if (existingFeature == null)
            {
                return NotFound("Özellik bulunamadı.");
            }
            existingFeature.SubTitle = feature.SubTitle;
            existingFeature.Title = feature.Title;
            existingFeature.Description = feature.Description;
            existingFeature.ImageUrl = feature.ImageUrl;
            _context.SaveChanges();
            return Ok("Özellik güncelleme işlemi başarıyla gerçekleşti.");
        }

        [HttpDelete]
        public IActionResult Delete(int id)
        {
            var feature = _context.Features.Find(id);
            if (feature == null)
            {
                return NotFound("Özellik bulunamadı.");
            }
            _context.Features.Remove(feature);
            _context.SaveChanges();
            return Ok("Özellik silme işlemi başarıyla gerçekleşti.");
        }
    }
}
