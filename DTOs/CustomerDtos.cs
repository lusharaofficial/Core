using System;
using System.ComponentModel.DataAnnotations;

namespace JewelleryEcommerceApi.DTOs
{
    public class CustomerInquiryDto
    {
        public int ID { get; set; }
        public int User_ID { get; set; }
        public string Subject { get; set; }
        public string Message { get; set; }
        public string Inquiry_Status { get; set; }
        public string Response { get; set; }
    }

    public class SubmitInquiryDto
    {
        [Required]
        public int UserId { get; set; }

        [Required]
        [StringLength(200)]
        public string Subject { get; set; }

        [Required]
        [StringLength(1000)]
        public string Message { get; set; }
    }

    public class UpdateInquiryDto
    {
        [Required]
        [StringLength(1000)]
        public string Response { get; set; }

        [Required]
        [StringLength(50)]
        public string Status { get; set; }

        [Required]
        public int AdminUserId { get; set; }
    }
}
