using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class SellerDashboard : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly OrderRepository _orderRepository = new OrderRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireLogin();
            if (!IsLoggedIn)
                return;

            if (!IsPostBack)
            {
                if (Session["SellerSuccess"] != null)
                {
                    pnlSuccess.Visible = true;
                    litSuccess.Text = Session["SellerSuccess"].ToString();
                    Session.Remove("SellerSuccess");
                }

                LoadSellerData();
            }
        }

        private void LoadSellerData()
        {
            if (CurrentUser == null)
                return;

            int sellerId = CurrentUser.UserID;
            litSellerName.Text = CurrentUser.FullName;

            // Load Stats
            var noteStats = _noteRepository.GetSellerStats(sellerId);
            litTotalNotes.Text = noteStats.TotalNotes.ToString();
            litApprovedNotes.Text = noteStats.ApprovedNotes.ToString();
            litPendingNotes.Text = noteStats.PendingNotes.ToString();

            var earningsStats = _orderRepository.GetSellerEarningsSummary(sellerId);
            litTotalSales.Text = earningsStats.TotalSalesCount.ToString();
            litTotalEarnings.Text = earningsStats.TotalEarnings.ToString("N2");

            // Bind GridView
            List<Note> notes = _noteRepository.GetSellerNotes(sellerId);
            gvUploadedNotes.DataSource = notes;
            gvUploadedNotes.DataBind();
        }

        protected void gvUploadedNotes_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteNote")
            {
                int noteId = Convert.ToInt32(e.CommandArgument);
                if (CurrentUser != null && noteId > 0)
                {
                    bool deleted = _noteRepository.DeleteNote(noteId, CurrentUser.UserID);
                    if (deleted)
                    {
                        pnlSuccess.Visible = true;
                        litSuccess.Text = "Note deleted successfully.";
                        LoadSellerData();
                    }
                }
            }
        }
    }
}
