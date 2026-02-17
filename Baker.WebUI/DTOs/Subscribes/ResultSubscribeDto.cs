using System;

namespace Baker.WebUI.DTOs.Subscribes
{
    public class ResultSubscribeDto
    {
        public int subscribeId { get; set; }
        public string email { get; set; }
        public bool isActive { get; set; }
        public DateTime createdDate { get; set; }
    }
}
