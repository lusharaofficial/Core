using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Product_Images")]
    public class ProductImage
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int Product_ID { get; set; }

        [Required]
        [StringLength(200)]
        public string Image_URL { get; set; }

        [StringLength(500)]
        public string Image_Description { get; set; }

        [Required]
        public bool Is_Primary { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        [ForeignKey("Product_ID")]
        public virtual Product Product { get; set; }
    }
}
