using System;

namespace Baker.WebUI.DTOs.Messages
{
    public class ResultMessageDto
    {
        public int messageId { get; set; }
        public string name { get; set; }
        public string email { get; set; }
        public string subject { get; set; }
        public string content { get; set; }
        public DateTime sendDate { get; set; }
        public bool isRead { get; set; }
    }
}
