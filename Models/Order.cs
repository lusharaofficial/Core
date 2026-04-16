using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Orders")]
    public class Order
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int User_ID { get; set; }

        [Required]
        public int Product_ID { get; set; }

        [Required]
        public int Quantity { get; set; }

        [Required]
        [Column(TypeName = "decimal(10, 2)")]
        public decimal Total_Amount { get; set; }

        [Required]
        [StringLength(50)]
        public string Order_Status { get; set; }

        [StringLength(100)]
        public string Shipping_Tracking_Number { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        [ForeignKey("User_ID")]
        public virtual User User { get; set; }

        [ForeignKey("Product_ID")]
        public virtual Product Product { get; set; }

        public virtual ICollection<OrderDetail> OrderDetails { get; set; }
        public virtual ICollection<UserOrder> UserOrders { get; set; }
    }
}
