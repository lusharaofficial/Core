using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace JewelleryEcommerceApi.Models
{
    [Table("User_Details")]
    public class UserDetail
    {
        [Key]
        [DatabaseGenerated(DatabaseGeneratedOption.Identity)]
        public int ID { get; set; }

        [Required]
        public int User_ID { get; set; }

        [Required]
        [StringLength(100)]
        public string First_Name { get; set; }

        [Required]
        [StringLength(100)]
        public string Last_Name { get; set; }

        [Required]
        [StringLength(15)]
        public string Mobile_Number { get; set; }

        [StringLength(200)]
        public string Address { get; set; }

        public bool Active { get; set; } = true;

        [Required]
        public DateTime Change_Date_Time { get; set; } = DateTime.UtcNow;

        [Required]
        [StringLength(50)]
        public string Change_UID { get; set; }

        [ForeignKey("User_ID")]
        public virtual User User { get; set; }
    }
}
