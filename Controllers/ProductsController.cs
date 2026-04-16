using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using System.Data;
using JewelleryEcommerceApi.DTOs;
using JewelleryEcommerceApi.Models;
using Microsoft.Extensions.Configuration;

namespace JewelleryEcommerceApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ProductsController : ControllerBase
    {
        private readonly string _connectionString;

        public ProductsController(IConfiguration configuration)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection");
        }

        private async Task<IDbConnection> CreateConnectionAsync()
        {
            var connection = new SqlConnection(_connectionString);
            await connection.OpenAsync();
            return connection;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<ProductDto>>> GetAllProducts()
        {
            try
            {
                using (var connection = await CreateConnectionAsync())
                {
                    var query = @"
                        SELECT 
                            p.ID,
                            p.Product_Name,
                            p.Price,
                            p.Quantity_In_Stock,
                            p.Product_Status,
                            pi.Image_URL,
                            pd.Product_Material,
                            pd.Product_Weight
                        FROM Products p
                        LEFT JOIN Product_Images pi ON p.ID = pi.Product_ID 
                            AND pi.Active = 1 
                            AND pi.Is_Primary = 1
                        LEFT JOIN Product_Details pd ON p.ID = pd.Product_ID 
                            AND pd.Active = 1
                        WHERE p.Active = 1
                        ORDER BY p.ID";

                    using (var command = new SqlCommand(query, (SqlConnection)connection))
                    {
                        var products = new List<ProductDto>();
                        using (var reader = await command.ExecuteReaderAsync())
                        {
                            while (await reader.ReadAsync())
                            {
                                products.Add(new ProductDto
                                {
                                    ID = reader.GetInt32(0),
                                    Product_Name = reader.GetString(1),
                                    Price = reader.GetDecimal(2),
                                    Quantity_In_Stock = reader.GetInt32(3),
                                    Product_Status = reader.GetString(4),
                                    ImageUrl = !await reader.IsDBNullAsync(5) ? reader.GetString(5) : null,
                                    Material = !await reader.IsDBNullAsync(6) ? reader.GetString(6) : null,
                                    Weight = !await reader.IsDBNullAsync(7) ? reader.GetString(7) : null
                                });
                            }
                        }
                        return Ok(products);
                    }
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        [HttpGet("{id}")]
        public async Task<ActionResult<ProductDto>> GetProductById(int id)
        {
            try
            {
                using (var connection = await CreateConnectionAsync())
                {
                    var query = @"
                        SELECT 
                            p.ID,
                            p.Product_Name,
                            p.Price,
                            p.Quantity_In_Stock,
                            p.Product_Status,
                            pi.Image_URL,
                            pd.Product_Material,
                            pd.Product_Weight
                        FROM Products p
                        LEFT JOIN Product_Images pi ON p.ID = pi.Product_ID 
                            AND pi.Active = 1 
                            AND pi.Is_Primary = 1
                        LEFT JOIN Product_Details pd ON p.ID = pd.Product_ID 
                            AND pd.Active = 1
                        WHERE p.Active = 1 AND p.ID = @ProductId";

                    using (var command = new SqlCommand(query, (SqlConnection)connection))
                    {
                        command.Parameters.AddWithValue("@ProductId", id);

                        using (var reader = await command.ExecuteReaderAsync())
                        {
                            if (await reader.ReadAsync())
                            {
                                var product = new ProductDto
                                {
                                    ID = reader.GetInt32(0),
                                    Product_Name = reader.GetString(1),
                                    Price = reader.GetDecimal(2),
                                    Quantity_In_Stock = reader.GetInt32(3),
                                    Product_Status = reader.GetString(4),
                                    ImageUrl = !await reader.IsDBNullAsync(5) ? reader.GetString(5) : null,
                                    Material = !await reader.IsDBNullAsync(6) ? reader.GetString(6) : null,
                                    Weight = !await reader.IsDBNullAsync(7) ? reader.GetString(7) : null
                                };
                                return Ok(product);
                            }
                            return NotFound($"Product with ID {id} not found");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        [HttpPost]
        public async Task<ActionResult<ProductDto>> CreateProduct([FromBody] CreateProductDto createProductDto)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                using (var connection = await CreateConnectionAsync())
                {
                    // Begin transaction
                    using (var transaction = ((SqlConnection)connection).BeginTransaction())
                    {
                        try
                        {
                            // Insert Product
                            var productQuery = @"
                                INSERT INTO Products (
                                    Product_Name, Price, Quantity_In_Stock, Product_Status, 
                                    Active, Change_Date_Time, Change_UID
                                ) VALUES (
                                    @ProductName, @Price, @QuantityInStock, @ProductStatus, 
                                    1, GETUTCDATE(), 'SYSTEM'
                                );
                                SELECT CAST(SCOPE_IDENTITY() as int);";

                            int productId;
                            using (var command = new SqlCommand(productQuery, (SqlConnection)connection, transaction))
                            {
                                command.Parameters.AddWithValue("@ProductName", createProductDto.Product_Name);
                                command.Parameters.AddWithValue("@Price", createProductDto.Price);
                                command.Parameters.AddWithValue("@QuantityInStock", createProductDto.Quantity_In_Stock);
                                command.Parameters.AddWithValue("@ProductStatus", createProductDto.Product_Status);
                                productId = (int)await command.ExecuteScalarAsync();
                            }

                            // Insert Product Details
                            var detailsQuery = @"
                                INSERT INTO Product_Details (
                                    Product_ID, Product_Material, Product_Weight,
                                    Active, Change_Date_Time, Change_UID
                                ) VALUES (
                                    @ProductId, @Material, @Weight,
                                    1, GETUTCDATE(), 'SYSTEM'
                                )";

                            using (var command = new SqlCommand(detailsQuery, (SqlConnection)connection, transaction))
                            {
                                command.Parameters.AddWithValue("@ProductId", productId);
                                command.Parameters.AddWithValue("@Material", createProductDto.Product_Material);
                                command.Parameters.AddWithValue("@Weight", createProductDto.Product_Weight);
                                await command.ExecuteNonQueryAsync();
                            }

                            await transaction.CommitAsync();

                            // Return the created product
                            return CreatedAtAction(
                                nameof(GetProductById),
                                new { id = productId },
                                await GetProductById(productId));
                        }
                        catch
                        {
                            await transaction.RollbackAsync();
                            throw;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        [HttpPut("{id}")]
        public async Task<IActionResult> UpdateProduct(int id, [FromBody] UpdateProductDto updateProductDto)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                using (var connection = await CreateConnectionAsync())
                {
                    // Check if product exists
                    var checkQuery = "SELECT COUNT(1) FROM Products WHERE ID = @ProductId AND Active = 1";
                    using (var command = new SqlCommand(checkQuery, (SqlConnection)connection))
                    {
                        command.Parameters.AddWithValue("@ProductId", id);
                        var exists = (int)await command.ExecuteScalarAsync() > 0;
                        if (!exists)
                        {
                            return NotFound($"Product with ID {id} not found");
                        }
                    }

                    // Begin transaction
                    using (var transaction = ((SqlConnection)connection).BeginTransaction())
                    {
                        try
                        {
                            var updateQuery = @"
                                UPDATE Products SET 
                                    Product_Name = COALESCE(@ProductName, Product_Name),
                                    Price = COALESCE(@Price, Price),
                                    Quantity_In_Stock = COALESCE(@QuantityInStock, Quantity_In_Stock),
                                    Product_Status = COALESCE(@ProductStatus, Product_Status),
                                    Change_Date_Time = GETUTCDATE(),
                                    Change_UID = 'SYSTEM'
                                WHERE ID = @ProductId AND Active = 1";

                            using (var command = new SqlCommand(updateQuery, (SqlConnection)connection, transaction))
                            {
                                command.Parameters.AddWithValue("@ProductId", id);
                                command.Parameters.AddWithValue("@ProductName", (object)updateProductDto.Product_Name ?? DBNull.Value);
                                command.Parameters.AddWithValue("@Price", (object)updateProductDto.Price ?? DBNull.Value);
                                command.Parameters.AddWithValue("@QuantityInStock", (object)updateProductDto.Quantity_In_Stock ?? DBNull.Value);
                                command.Parameters.AddWithValue("@ProductStatus", (object)updateProductDto.Product_Status ?? DBNull.Value);
                                
                                await command.ExecuteNonQueryAsync();
                            }

                            await transaction.CommitAsync();
                            return NoContent();
                        }
                        catch
                        {
                            await transaction.RollbackAsync();
                            throw;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        [HttpDelete("{id}")]
        public async Task<IActionResult> DeleteProduct(int id)
        {
            try
            {
                using (var connection = await CreateConnectionAsync())
                {
                    // Check if product exists
                    var checkQuery = "SELECT COUNT(1) FROM Products WHERE ID = @ProductId AND Active = 1";
                    using (var command = new SqlCommand(checkQuery, (SqlConnection)connection))
                    {
                        command.Parameters.AddWithValue("@ProductId", id);
                        var exists = (int)await command.ExecuteScalarAsync() > 0;
                        if (!exists)
                        {
                            return NotFound($"Product with ID {id} not found");
                        }
                    }

                    // Soft delete the product and related records
                    using (var transaction = ((SqlConnection)connection).BeginTransaction())
                    {
                        try
                        {
                            var queries = new[]
                            {
                                "UPDATE Products SET Active = 0, Change_Date_Time = GETUTCDATE(), Change_UID = 'SYSTEM' WHERE ID = @ProductId",
                                "UPDATE Product_Details SET Active = 0, Change_Date_Time = GETUTCDATE(), Change_UID = 'SYSTEM' WHERE Product_ID = @ProductId",
                                "UPDATE Product_Images SET Active = 0, Change_Date_Time = GETUTCDATE(), Change_UID = 'SYSTEM' WHERE Product_ID = @ProductId"
                            };

                            foreach (var query in queries)
                            {
                                using (var command = new SqlCommand(query, (SqlConnection)connection, transaction))
                                {
                                    command.Parameters.AddWithValue("@ProductId", id);
                                    await command.ExecuteNonQueryAsync();
                                }
                            }

                            await transaction.CommitAsync();
                            return NoContent();
                        }
                        catch
                        {
                            await transaction.RollbackAsync();
                            throw;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }
    }
}
