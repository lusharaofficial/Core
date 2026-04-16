using System;
using System.Collections.Generic;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using JewelleryEcommerceApi.DTOs;
using JewelleryEcommerceApi.Models;
using JewelleryEcommerceApi.Data;
using System.Linq;

namespace JewelleryEcommerceApi.Controllers
{
    [ApiController]
    [Route("api/customers")]
    public class CustomersController : ControllerBase
    {
        private readonly ApplicationDbContext _context;

        public CustomersController(ApplicationDbContext context)
        {
            _context = context;
        }

        [HttpPost("inquiry")]
        public async Task<ActionResult<CustomerInquiryDto>> SubmitInquiry([FromBody] SubmitInquiryDto inquiryDto)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                var inquiry = new CustomerInquiry
                {
                    User_ID = inquiryDto.UserId,
                    Subject = inquiryDto.Subject,
                    Message = inquiryDto.Message,
                    Inquiry_Status = "New",
                    Active = true,
                    Change_Date_Time = DateTime.UtcNow,
                    Change_UID = inquiryDto.UserId.ToString()
                };

                _context.CustomerInquiries.Add(inquiry);
                await _context.SaveChangesAsync();

                var responseDto = new CustomerInquiryDto
                {
                    ID = inquiry.ID,
                    Subject = inquiry.Subject,
                    Message = inquiry.Message,
                    Inquiry_Status = inquiry.Inquiry_Status,
                    Response = inquiry.Response,
                    User_ID = inquiry.User_ID
                };

                return Ok(responseDto);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }

        [HttpGet("{userId}/inquiries")]
        public async Task<ActionResult<IEnumerable<CustomerInquiryDto>>> GetUserInquiries(int userId)
        {
            try
            {
                var inquiries = await _context.CustomerInquiries
                    .Where(i => i.User_ID == userId && i.Active)
                    .Select(i => new CustomerInquiryDto
                    {
                        ID = i.ID,
                        Subject = i.Subject,
                        Message = i.Message,
                        Inquiry_Status = i.Inquiry_Status,
                        Response = i.Response,
                        User_ID = i.User_ID
                    })
                    .ToListAsync();

                return Ok(inquiries);
            }
            catch (Exception ex)
            {
                return StatusCode(500, $"Internal server error: {ex.Message}");
            }
        }
    }
}
