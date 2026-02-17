namespace Baker.WebUI.DTOs.AddressInfos
{
    public class ResultAddressInfoDto
    {
        public int addressInfoId { get; set; }
        public string address { get; set; }
        public string phone { get; set; }
        public string email { get; set; }
        public string openHours { get; set; }
        public string mapUrl { get; set; }
    }
}
