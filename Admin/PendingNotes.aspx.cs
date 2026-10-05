using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class PendingNotes : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireAdmin();
            if (!IsAdmin)
                return;

            if (!IsPostBack)
            {
                BindPendingNotes();
            }
        }

        private void BindPendingNotes()
        {
            NoteStatSummary stats = _noteRepository.GetAdminPlatformNoteStats();
            litPendingPill.Text = stats.PendingNotes.ToString();
            litApprovedPill.Text = stats.ApprovedNotes.ToString();
            litRejectedPill.Text = stats.RejectedNotes.ToString();

            List<Note> list = _noteRepository.GetPendingNotes();
            if (list.Count > 0)
            {
                rptPendingNotes.Visible = true;
                pnlNoPending.Visible = false;
                rptPendingNotes.DataSource = list;
                rptPendingNotes.DataBind();
            }
            else
            {
                rptPendingNotes.Visible = false;
                pnlNoPending.Visible = true;
            }
        }

        protected void rptPendingNotes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            RepeaterItem item = rptPendingNotes.Items[index];

            HiddenField hfID = item.FindControl("hfNoteID") as HiddenField;
            TextBox txtPrice = item.FindControl("txtFinalPrice") as TextBox;
            TextBox txtComment = item.FindControl("txtAdminComment") as TextBox;

            if (hfID == null || string.IsNullOrEmpty(hfID.Value))
                return;

            int noteId = Convert.ToInt32(hfID.Value);
            string comment = txtComment != null ? txtComment.Text.Trim() : "";

            if (e.CommandName == "Approve")
            {
                decimal finalPrice = 0m;
                if (txtPrice != null)
                {
                    decimal.TryParse(txtPrice.Text.Trim(), out finalPrice);
                }
                if (finalPrice <= 0)
                {
                    finalPrice = 79.00m;
                }

                bool success = _noteRepository.ApproveNote(noteId, finalPrice, comment);
                if (success)
                {
                    _activityLogRepository.LogActivity("Note Approved", CurrentUser.UserID, string.Format("Approved note #{0} with price set to Rs. {1:0.00}", noteId, finalPrice));
                    pnlSuccess.Visible = true;
                    litSuccess.Text = string.Format("Note #{0} has been approved successfully with selling price Rs. {1:0.00}!", noteId, finalPrice);
                    pnlAlert.Visible = false;
                    BindPendingNotes();
                }
                else
                {
                    pnlAlert.Visible = true;
                    litMessage.Text = "Failed to approve note due to database error.";
                }
            }
            else if (e.CommandName == "Reject")
            {
                bool success = _noteRepository.RejectNote(noteId, comment);
                if (success)
                {
                    _activityLogRepository.LogActivity("Note Rejected", CurrentUser.UserID, string.Format("Rejected note #{0}. Reason: {1}", noteId, comment));
                    pnlSuccess.Visible = true;
                    litSuccess.Text = string.Format("Note #{0} has been rejected.", noteId);
                    pnlAlert.Visible = false;
                    BindPendingNotes();
                }
                else
                {
                    pnlAlert.Visible = true;
                    litMessage.Text = "Failed to reject note due to database error.";
                }
            }
        }
    }
}
