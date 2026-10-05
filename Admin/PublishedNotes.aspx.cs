using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class PublishedNotes : BasePage
    {
        private readonly OrderRepository _orderRepository = new OrderRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireAdmin();
            if (!IsAdmin)
                return;

            if (!IsPostBack)
            {
                LoadFinancialData("All");
            }
        }

        protected void btnFilterStatus_Click(object sender, EventArgs e)
        {
            Button btn = sender as Button;
            if (btn != null)
            {
                string status = btn.CommandArgument;
                LoadFinancialData(status);
            }
        }

        private void LoadFinancialData(string statusFilter)
        {
            var summary = _orderRepository.GetAdminFinancialSummary();
            litTotalRevenue.Text = summary.TotalRevenue.ToString("N2");
            litPlatformEarnings.Text = summary.PlatformEarnings.ToString("N2");
            litSellerPayouts.Text = summary.SellerPayouts.ToString("N2");

            List<Order> orders = _orderRepository.GetAllOrdersAdmin(statusFilter);
            gvOrders.DataSource = orders;
            gvOrders.DataBind();
        }
    }
}
