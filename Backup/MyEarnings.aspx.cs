using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class MyEarnings : BasePage
    {
        private readonly OrderRepository _orderRepository = new OrderRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireLogin();
            if (!IsLoggedIn)
                return;

            if (!IsPostBack)
            {
                LoadEarnings();
            }
        }

        private void LoadEarnings()
        {
            if (CurrentUser == null)
                return;

            int sellerId = CurrentUser.UserID;
            var summary = _orderRepository.GetSellerEarningsSummary(sellerId);

            litTotalEarnings.Text = summary.TotalEarnings.ToString("N2");
            litTotalSalesCount.Text = summary.TotalSalesCount.ToString();
            litThisMonthEarnings.Text = summary.ThisMonthEarnings.ToString("N2");
            litCurrentMonthCard.Text = summary.ThisMonthEarnings.ToString("0");
            litPendingPayouts.Text = summary.PendingPayouts.ToString("N2");

            List<Order> sales = _orderRepository.GetSellerRecentSales(sellerId);
            gvRecentSales.DataSource = sales;
            gvRecentSales.DataBind();
        }
    }
}
