using System;

namespace NoteVerse.Models
{
    public class Order
    {
        public int OrderID { get; set; }
        public string OrderNumber { get; set; }
        public int BuyerID { get; set; }
        public string BuyerName { get; set; }
        public int NoteID { get; set; }
        public string NoteTitle { get; set; }
        public decimal Amount { get; set; }
        public decimal CommissionAmount { get; set; } // 20%
        public decimal SellerEarning { get; set; }    // 80%
        public string PaymentMethod { get; set; }
        public string PaymentStatus { get; set; }
        public DateTime PurchasedAt { get; set; }
    }
}
