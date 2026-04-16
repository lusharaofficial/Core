using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Users")]
    public class User
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        [StringLength(50)]
        public string Username { get; set; }

        [Required]
        [StringLength(100)]
        [EmailAddress]
        public string Email { get; set; }

        [Required]
        [StringLength(100)]
        public string Password_Hash { get; set; }

        [Required]
        [StringLength(20)]
        public string User_Type { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        public virtual UserDetail UserDetail { get; set; }
        public virtual ICollection<Order> Orders { get; set; }
        public virtual ICollection<UserOrder> UserOrders { get; set; }
        public virtual ICollection<DeliveryAddress> DeliveryAddresses { get; set; }
        public virtual ICollection<CustomerInquiry> CustomerInquiries { get; set; }
    }
}
