using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("User_Order")]
    public class UserOrder
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int User_ID { get; set; }

        [Required]
        public int Order_ID { get; set; }

        [StringLength(50)]
        public string Discount_Code { get; set; }

        [Column(TypeName = "decimal(10, 2)")]
        public decimal? Discount_Amount { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        [ForeignKey("User_ID")]
        public virtual User User { get; set; }

        [ForeignKey("Order_ID")]
        public virtual Order Order { get; set; }
    }
}
