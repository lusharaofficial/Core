using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Order_Details")]
    public class OrderDetail
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int Order_ID { get; set; }

        [Required]
        public int Product_ID { get; set; }

        [Required]
        public int Del_Address_ID { get; set; }

        public DateTime? Delivery_Date { get; set; }

        [Required]
        public DateTime Ordered_On { get; set; } = DateTime.UtcNow;

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        [ForeignKey("Order_ID")]
        public virtual Order Order { get; set; }

        [ForeignKey("Product_ID")]
        public virtual Product Product { get; set; }

        [ForeignKey("Del_Address_ID")]
        public virtual DeliveryAddress DeliveryAddress { get; set; }
    }
}
