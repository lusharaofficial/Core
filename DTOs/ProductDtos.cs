using System;
using System.ComponentModel.DataAnnotations;

namespace JewelleryEcommerceApi.DTOs
{
    public class ProductDto
    {
        public int ID { get; set; }
        public string Product_Name { get; set; }
        public string Slug { get; set; }
        public decimal Price { get; set; }
        public int StockQuantity { get; set; }
        // Backwards-compatible aliases expected by existing controllers
        public int Quantity_In_Stock { get => StockQuantity; set => StockQuantity = value; }
        public string Product_Status { get; set; }
        public int? CategoryId { get; set; }
        public string CategoryName { get; set; }
        public string ImageUrl { get; set; }
        public string Material { get; set; }
        public string Product_Material { get => Material; set => Material = value; }
        public string Weight { get; set; }
        public string Product_Weight { get => Weight; set => Weight = value; }
        public DateTime? CreatedAt { get; set; }
        public DateTime? UpdatedAt { get; set; }
    }

    public class CreateProductDto
    {
        [Required]
        [StringLength(150)]
        public string Product_Name { get; set; }

        [StringLength(150)]
        public string Slug { get; set; }

        [Required]
        [Range(0.00, 9999999.99)]
        public decimal Price { get; set; }

        [Required]
        [Range(0, int.MaxValue)]
        public int StockQuantity { get; set; }
        public int Quantity_In_Stock { get => StockQuantity; set => StockQuantity = value; }

        [StringLength(50)]
        public string Product_Status { get; set; }

        public int? CategoryId { get; set; }

        [StringLength(200)]
        public string ImageUrl { get; set; }

        [StringLength(100)]
        public string Material { get; set; }
        public string Product_Material { get => Material; set => Material = value; }

        [StringLength(50)]
        public string Weight { get; set; }
        public string Product_Weight { get => Weight; set => Weight = value; }
    }

    public class UpdateProductDto
    {
        [StringLength(150)]
        public string Product_Name { get; set; }

        [StringLength(150)]
        public string Slug { get; set; }

        [Range(0.00, 9999999.99)]
        public decimal? Price { get; set; }

        [Range(0, int.MaxValue)]
        public int? StockQuantity { get; set; }
        public int? Quantity_In_Stock { get => StockQuantity; set => StockQuantity = value; }

        [StringLength(50)]
        public string Product_Status { get; set; }

        public int? CategoryId { get; set; }

        [StringLength(200)]
        public string ImageUrl { get; set; }

        [StringLength(100)]
        public string Material { get; set; }
        public string Product_Material { get => Material; set => Material = value; }

        [StringLength(50)]
        public string Weight { get; set; }
        public string Product_Weight { get => Weight; set => Weight = value; }
    }
}
