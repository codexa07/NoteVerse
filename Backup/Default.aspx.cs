using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class Default : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPopularNotes();
            }
        }

        private void LoadPopularNotes()
        {
            List<Note> notes = _noteRepository.GetApprovedNotes(null, null, null, null, null, null, null, "popular");
            // Take top 4 for home page display
            if (notes.Count > 4)
            {
                notes = notes.GetRange(0, 4);
            }
            rptPopularNotes.DataSource = notes;
            rptPopularNotes.DataBind();
        }

        protected void btnSearchHero_Click(object sender, EventArgs e)
        {
            string query = txtSearchHero.Text.Trim();
            if (!string.IsNullOrEmpty(query))
            {
                Response.Redirect("~/Explore.aspx?search=" + Server.UrlEncode(query));
            }
            else
            {
                Response.Redirect("~/Explore.aspx");
            }
        }
    }
}
