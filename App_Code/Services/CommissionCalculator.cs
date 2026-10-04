using System;

namespace NoteVerse.Services
{
    public class CommissionResult
    {
        public decimal TotalAmount { get; set; }
        public decimal AdminCommission { get; set; } // 20%
        public decimal SellerEarning { get; set; }    // 80%

        public CommissionResult(decimal totalAmount, decimal adminCommission, decimal sellerEarning)
        {
            TotalAmount = totalAmount;
            AdminCommission = adminCommission;
            SellerEarning = sellerEarning;
        }
    }

    public interface ICommissionCalculator
    {
        CommissionResult Calculate(decimal totalAmount);
    }

    public class StandardCommissionCalculator : ICommissionCalculator
    {
        private const decimal AdminRate = 0.20m; // 20% NoteVerse Commission

        public CommissionResult Calculate(decimal totalAmount)
        {
            decimal adminCommission = Math.Round(totalAmount * AdminRate, 2);
            decimal sellerEarning = totalAmount - adminCommission;
            return new CommissionResult(totalAmount, adminCommission, sellerEarning);
        }
    }
}
