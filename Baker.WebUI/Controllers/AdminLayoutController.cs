using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;

namespace Baker.WebUI.Controllers
{
    public class AdminLayoutController : Controller
    {
        private readonly IHttpClientFactory _httpClientFactory;

        public AdminLayoutController(IHttpClientFactory httpClientFactory)
        {
            _httpClientFactory = httpClientFactory;
        }

        public async Task<IActionResult> Index()
        {
            var client = _httpClientFactory.CreateClient();
            var baseUrl = "https://localhost:7283/api";

            ViewBag.ProductCount = await GetCount(client, $"{baseUrl}/Product/count-product");
            ViewBag.CategoryCount = await GetCount(client, $"{baseUrl}/Category/count-category");
            ViewBag.ChefCount = await GetCount(client, $"{baseUrl}/Chef/count-chef");
            ViewBag.ServiceCount = await GetCount(client, $"{baseUrl}/Services/count-service");
            ViewBag.MessageCount = await GetCount(client, $"{baseUrl}/Message/count-message");
            ViewBag.GalleryCount = await GetCount(client, $"{baseUrl}/Gallery/count-gallery");

            return View();
        }

        private async Task<int> GetCount(HttpClient client, string url)
        {
            try
            {
                var response = await client.GetAsync(url);
                if (response.IsSuccessStatusCode)
                {
                    var json = await response.Content.ReadAsStringAsync();
                    return int.Parse(json);
                }
            }
            catch { }
            return 0;
        }
    }
}
