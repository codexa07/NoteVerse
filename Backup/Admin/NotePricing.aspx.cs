using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;
using NoteVerse.Services;

namespace NoteVerse.Admin
{
    public partial class NotePricing : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();
        private readonly StandardCommissionCalculator _commissionCalculator = new StandardCommissionCalculator();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireAdmin();
            if (!IsAdmin)
                return;

            if (!IsPostBack)
            {
                int noteId = 0;
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int.TryParse(Request.QueryString["id"], out noteId);
                }

                if (noteId <= 0)
                {
                    Response.Redirect("PendingNotes.aspx");
                    return;
                }

                LoadNotePricing(noteId);
            }
        }

        private void LoadNotePricing(int noteId)
        {
            Note note = _noteRepository.GetNoteById(noteId);
            if (note == null)
            {
                Response.Redirect("PendingNotes.aspx");
                return;
            }

            ViewState["PricingNoteID"] = note.NoteID;

            litTitle.Text = note.Title;
            litSubject.Text = note.Subject;
            litSemester.Text = note.Semester.ToString();
            litUniversity.Text = note.University;
            litPages.Text = note.PageCount.ToString();
            litSeller.Text = note.SellerName;
            litSuggestedPrice.Text = note.SuggestedPrice.ToString("0");

            decimal finalPrice = note.FinalPrice > 0 ? note.FinalPrice : (note.SuggestedPrice > 0 ? note.SuggestedPrice : 79.00m);
            txtFinalPrice.Text = finalPrice.ToString("0");

            UpdateCommissionBreakdown(finalPrice);
        }

        protected void txtFinalPrice_TextChanged(object sender, EventArgs e)
        {
            decimal price = 0m;
            decimal.TryParse(txtFinalPrice.Text.Trim(), out price);
            UpdateCommissionBreakdown(price);
        }

        private void UpdateCommissionBreakdown(decimal price)
        {
            CommissionResult comm = _commissionCalculator.Calculate(price);
            litBreakdownFinal.Text = comm.TotalAmount.ToString("0.00");
            litBreakdownCommission.Text = comm.AdminCommission.ToString("0.00");
            litBreakdownSeller.Text = comm.SellerEarning.ToString("0.00");
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            int noteId = ViewState["PricingNoteID"] != null ? Convert.ToInt32(ViewState["PricingNoteID"]) : 0;
            if (noteId <= 0)
                return;

            decimal finalPrice = 0m;
            decimal.TryParse(txtFinalPrice.Text.Trim(), out finalPrice);
            if (finalPrice <= 0)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Please enter a valid final price greater than Rs. 0.";
                return;
            }

            string comment = txtComment.Text.Trim();

            bool success = _noteRepository.ApproveNote(noteId, finalPrice, comment);
            if (success)
            {
                _activityLogRepository.LogActivity("Note Approved", CurrentUser.UserID, string.Format("Approved note #{0} with price set to Rs. {1:0.00}", noteId, finalPrice));
                Response.Redirect("PendingNotes.aspx");
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Failed to update note pricing. Please try again.";
            }
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            int noteId = ViewState["PricingNoteID"] != null ? Convert.ToInt32(ViewState["PricingNoteID"]) : 0;
            if (noteId <= 0)
                return;

            string comment = txtComment.Text.Trim();

            bool success = _noteRepository.RejectNote(noteId, comment);
            if (success)
            {
                _activityLogRepository.LogActivity("Note Rejected", CurrentUser.UserID, string.Format("Rejected note #{0}. Reason: {1}", noteId, comment));
                Response.Redirect("PendingNotes.aspx");
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Failed to reject note.";
            }
        }
    }
}
