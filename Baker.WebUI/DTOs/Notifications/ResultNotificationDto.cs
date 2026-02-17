using System;

namespace Baker.WebUI.DTOs.Notifications
{
    public class ResultNotificationDto
    {
        public int notificationId { get; set; }
        public string title { get; set; }
        public string description { get; set; }
        public bool isRead { get; set; }
        public DateTime createdDate { get; set; }
    }
}
