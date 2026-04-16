using System;
using System.ComponentModel.DataAnnotations;

namespace JewelleryEcommerceApi.DTOs
{
    public class CategoryDto
    {
        public int ID { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }

        public DateTime? CreatedAt { get; set; }
        public DateTime? UpdatedAt { get; set; }
    }

    public class CreateCategoryDto
    {
        [Required]
        [StringLength(100)]
        public string Name { get; set; }

        [StringLength(500)]
        public string Description { get; set; }

    }

    public class UpdateCategoryDto
    {
        public int Id { get; set; }
        [StringLength(100)]
        public string Name { get; set; }

        [StringLength(500)]
        public string Description { get; set; }

    }
}
