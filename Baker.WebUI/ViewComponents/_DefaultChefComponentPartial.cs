using Baker.WebUI.DTOs.Chefs;
using Microsoft.AspNetCore.Mvc;
using System.Net.Http;

namespace Baker.WebUI.ViewComponents
{

    public class _DefaultChefComponentPartial : Microsoft.AspNetCore.Mvc.ViewComponent
    {
        private readonly IHttpClientFactory _httpClientFactory;
        public _DefaultChefComponentPartial(IHttpClientFactory httpClientFactory)
        {
            _httpClientFactory = httpClientFactory;
        }
        public async Task<Microsoft.AspNetCore.Mvc.IViewComponentResult> InvokeAsync()
        {
            var client = _httpClientFactory.CreateClient();
            var response = await client.GetAsync("https://localhost:7283/api/Chef");
            if (response.IsSuccessStatusCode)
            {
                var jsonString = await response.Content.ReadAsStringAsync();
                var values = Newtonsoft.Json.JsonConvert.DeserializeObject<List<ResultChefDto>>(jsonString);
                return View(values);
            }
            return View();
        }
    }
    
}
