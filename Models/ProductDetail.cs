using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("Product_Details")]
    public class ProductDetail
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int Product_ID { get; set; }

        [Required]
        [StringLength(100)]
        public string Product_Material { get; set; }

        [Required]
        [StringLength(50)]
        public string Product_Weight { get; set; }

        [StringLength(500)]
        public string Special_Notes { get; set; }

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
