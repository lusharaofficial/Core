using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using JewelleryEcommerceApi.Models;
using JewelleryEcommerceApi.DTOs;
using JewelleryEcommerceApi.Data;

namespace JewelleryEcommerceApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class CategoriesController : ControllerBase
    {
        private readonly ApplicationDbContext _context;

        public CategoriesController(ApplicationDbContext context)
        {
            _context = context;
        }

        // CreateCategory - inserts a new category (expects JSON { Name, Description })
        [HttpPost("CreateCategory")]
        public async Task<IActionResult> CreateCategory([FromBody] CreateCategoryDto dto)
        {
            if (dto == null || string.IsNullOrWhiteSpace(dto.Name))
                return BadRequest("'name' is required.");

            try
            {
                var category = new Category
                {
                    Category_Name = dto.Name,
                    Description = dto.Description,
                    Product_ID = 1, // default grouping; change if you want to pass this in
                    Active = true,
                    Change_Date_Time = DateTime.UtcNow,
                    Change_UID = "system"
                };

                _context.Categories.Add(category);
                await _context.SaveChangesAsync();

                var result = new CategoryDto { ID = category.ID, Name = category.Category_Name, Description = category.Description, CreatedAt = category.Change_Date_Time };
                return CreatedAtAction(nameof(FetchCategory), new { id = category.ID }, result);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        // FetchCategory - returns all active categories with id, name and description
        [HttpGet("FetchCategory")]
        public async Task<IActionResult> FetchCategory()
        {
            try
            {
                var list = await _context.Categories
                    .Where(c => c.Active)
                    .Select(c => new CategoryDto { ID = c.ID, Name = c.Category_Name, Description = c.Description, CreatedAt = c.Change_Date_Time })
                    .ToListAsync();

                return Ok(list);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        // UpdateCategory - updates name/description for a given id
        [HttpPut("UpdateCategory")]
        public async Task<IActionResult> UpdateCategory([FromBody] UpdateCategoryDto dto)
        {
            if (dto == null || dto.Id <= 0)
                return BadRequest("'id' is required and must be > 0.");

            try
            {
                var category = await _context.Categories.FindAsync(dto.Id);
                if (category == null)
                    return NotFound();

                if (!string.IsNullOrWhiteSpace(dto.Name))
                    category.Category_Name = dto.Name;

                category.Description = dto.Description; // allow null/empty to clear
                category.Change_Date_Time = DateTime.UtcNow;
                category.Change_UID = "system";

                _context.Categories.Update(category);
                await _context.SaveChangesAsync();

                var result = new CategoryDto { ID = category.ID, Name = category.Category_Name, Description = category.Description, UpdatedAt = category.Change_Date_Time };
                return Ok(result);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        // DeleteCategory - soft-delete by setting Active = false
        [HttpDelete("DeleteCategory/{id}")]
        public async Task<IActionResult> DeleteCategory(int id)
        {
            if (id <= 0) return BadRequest("Invalid id.");

            try
            {
                var category = await _context.Categories.FindAsync(id);
                if (category == null) return NotFound();

                category.Active = false;
                category.Change_Date_Time = DateTime.UtcNow;
                category.Change_UID = "system";

                _context.Categories.Update(category);
                await _context.SaveChangesAsync();

                var result = new CategoryDto { ID = category.ID, Name = category.Category_Name, Description = category.Description, UpdatedAt = category.Change_Date_Time };
                return Ok(result);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }
    }
}
