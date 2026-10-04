using System;

namespace NoteVerse.Models
{
    public class Note
    {
        public int NoteID { get; set; }
        public int SellerID { get; set; }
        public string SellerName { get; set; }
        public string Title { get; set; }
        public string University { get; set; }
        public string Course { get; set; }
        public string Branch { get; set; }
        public int Semester { get; set; }
        public string Subject { get; set; }
        public string Description { get; set; }
        public string FilePath { get; set; }
        public decimal SuggestedPrice { get; set; }
        public decimal FinalPrice { get; set; }
        public string Status { get; set; } // "Pending", "Approved", "Rejected"
        public string AdminComment { get; set; }
        public int PageCount { get; set; }
        public decimal Rating { get; set; }
        public int TotalReviews { get; set; }
        public int TotalSales { get; set; }
        public DateTime UploadedAt { get; set; }

        public string GetStatusBadgeClass()
        {
            switch (Status?.ToLower())
            {
                case "approved":
                    return "bg-success";
                case "pending":
                    return "bg-warning";
                case "rejected":
                    return "bg-danger";
                default:
                    return "bg-secondary";
            }
        }
    }
}
