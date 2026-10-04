using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class NoteDetails : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly OrderRepository _orderRepository = new OrderRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int noteId = 0;
                if (!string.IsNullOrEmpty(Request.QueryString["id"]))
                {
                    int.TryParse(Request.QueryString["id"], out noteId);
                }

                if (noteId <= 0)
                {
                    Response.Redirect("Explore.aspx");
                    return;
                }

                LoadNoteDetails(noteId);
            }
        }

        private void LoadNoteDetails(int noteId)
        {
            Note note = _noteRepository.GetNoteById(noteId);
            if (note == null)
            {
                Response.Redirect("Explore.aspx");
                return;
            }

            ViewState["NoteID"] = note.NoteID;
            ViewState["NotePrice"] = note.FinalPrice;

            litTitle.Text = note.Title;
            litSubject.Text = note.Subject;
            litSemester.Text = note.Semester.ToString();
            litUniversity.Text = note.University;
            litRating.Text = note.Rating.ToString("0.0");
            litReviews.Text = note.TotalReviews.ToString();
            litPages.Text = note.PageCount.ToString();
            litFooterPages.Text = note.PageCount.ToString();
            litPreviewPagesCount.Text = note.PageCount.ToString();
            litSeller.Text = note.SellerName + " • " + note.Course + " " + note.Branch;
            litDescription.Text = note.Description;
            litPrice.Text = note.FinalPrice.ToString("0");

            // Check if logged in user has already purchased
            if (IsLoggedIn)
            {
                if (_orderRepository.UserHasPurchased(CurrentUser.UserID, note.NoteID))
                {
                    btnBuyNow.Text = "✓ Already Purchased (View Note)";
                    btnBuyNow.CssClass = "btn btn-outline btn-full btn-lg";
                }
            }
        }

        protected void btnBuyNow_Click(object sender, EventArgs e)
        {
            if (!IsLoggedIn)
            {
                Response.Redirect("~/Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            int noteId = ViewState["NoteID"] != null ? Convert.ToInt32(ViewState["NoteID"]) : 0;
            if (noteId > 0)
            {
                if (_orderRepository.UserHasPurchased(CurrentUser.UserID, noteId))
                {
                    Response.Redirect("~/MyPurchases.aspx");
                }
                else
                {
                    Response.Redirect("~/Checkout.aspx?noteId=" + noteId);
                }
            }
        }

        protected void btnPreviewPages_Click(object sender, EventArgs e)
        {
            pnlPreviewModal.Visible = true;
        }

        protected void btnClosePreview_Click(object sender, EventArgs e)
        {
            pnlPreviewModal.Visible = false;
        }
    }
}
