using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Products")]
    public class Product
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        [StringLength(100)]
        public string Product_Name { get; set; }

        [Required]
        [Column(TypeName = "decimal(10, 2)")]
        public decimal Price { get; set; }

        [Required]
        public int Quantity_In_Stock { get; set; }

        [Required]
        [StringLength(50)]
        public string Product_Status { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        public virtual ICollection<Category> Categories { get; set; }
        public virtual ICollection<Collection> Collections { get; set; }
        public virtual ICollection<ProductImage> ProductImages { get; set; }
        public virtual ICollection<ProductDetail> ProductDetails { get; set; }
        public virtual ICollection<Order> Orders { get; set; }
        public virtual ICollection<OrderDetail> OrderDetails { get; set; }
    }
}
