using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class MyPurchases : BasePage
    {
        private readonly OrderRepository _orderRepository = new OrderRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireLogin();
            if (!IsLoggedIn)
                return;

            if (!IsPostBack)
            {
                if (Session["PurchaseSuccess"] != null)
                {
                    pnlSuccess.Visible = true;
                    litSuccess.Text = Session["PurchaseSuccess"].ToString();
                    Session.Remove("PurchaseSuccess");
                }

                BindPurchases();
            }
        }

        private void BindPurchases()
        {
            if (CurrentUser == null)
                return;

            List<Order> list = _orderRepository.GetPurchasesByBuyer(CurrentUser.UserID);
            if (list.Count > 0)
            {
                rptPurchases.Visible = true;
                pnlNoPurchases.Visible = false;
                rptPurchases.DataSource = list;
                rptPurchases.DataBind();
            }
            else
            {
                rptPurchases.Visible = false;
                pnlNoPurchases.Visible = true;
            }
        }

        protected void rptPurchases_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ViewNote")
            {
                int noteId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("~/NoteDetails.aspx?id=" + noteId);
            }
        }
    }
}
