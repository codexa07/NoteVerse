using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class Checkout : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly OrderRepository _orderRepository = new OrderRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireLogin();
            if (!IsLoggedIn)
                return;

            if (!IsPostBack)
            {
                int noteId = 0;
                if (!string.IsNullOrEmpty(Request.QueryString["noteId"]))
                {
                    int.TryParse(Request.QueryString["noteId"], out noteId);
                }

                if (noteId <= 0)
                {
                    Response.Redirect("Explore.aspx");
                    return;
                }

                LoadCheckoutDetails(noteId);
            }
        }

        private void LoadCheckoutDetails(int noteId)
        {
            Note note = _noteRepository.GetNoteById(noteId);
            if (note == null || !note.Status.Equals("Approved", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("Explore.aspx");
                return;
            }

            // Check if user has already bought this note
            if (_orderRepository.UserHasPurchased(CurrentUser.UserID, note.NoteID))
            {
                Response.Redirect("MyPurchases.aspx");
                return;
            }

            ViewState["CheckoutNoteID"] = note.NoteID;
            ViewState["CheckoutAmount"] = note.FinalPrice;

            litNoteTitle.Text = note.Title;
            litSellerName.Text = note.SellerName;
            litPages.Text = note.PageCount.ToString();
            litNotePrice.Text = note.FinalPrice.ToString("0.00");
            litTotalPrice.Text = note.FinalPrice.ToString("0.00");
        }

        protected void rblPaymentMethod_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlUPI.Visible = rblPaymentMethod.SelectedValue == "UPI";
        }

        protected void btnPayNow_Click(object sender, EventArgs e)
        {
            int noteId = ViewState["CheckoutNoteID"] != null ? Convert.ToInt32(ViewState["CheckoutNoteID"]) : 0;
            decimal amount = ViewState["CheckoutAmount"] != null ? Convert.ToDecimal(ViewState["CheckoutAmount"]) : 0m;

            if (noteId <= 0 || amount <= 0)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Invalid transaction parameters.";
                return;
            }

            try
            {
                string orderNumber;
                string paymentMethod = rblPaymentMethod.SelectedValue;

                bool success = _orderRepository.CreateOrder(CurrentUser.UserID, noteId, amount, paymentMethod, out orderNumber);
                if (success)
                {
                    _activityLogRepository.LogActivity("Payment Received", CurrentUser.UserID, string.Format("Purchased note #{0} for Rs. {1:0.00} via {2} (Order #{3})", noteId, amount, paymentMethod, orderNumber));

                    Session["PurchaseSuccess"] = "Payment successful! Your purchased note is now unlocked and available in your library.";
                    Response.Redirect("~/MyPurchases.aspx");
                }
                else
                {
                    pnlAlert.Visible = true;
                    litMessage.Text = "Payment processing failed. Please try again.";
                }
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "An error occurred during payment processing: " + ex.Message;
            }
        }
    }
}
