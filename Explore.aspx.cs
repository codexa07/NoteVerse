using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class Explore : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(Request.QueryString["search"]))
                {
                    txtSearch.Text = Request.QueryString["search"];
                }
                if (!string.IsNullOrEmpty(Request.QueryString["subject"]))
                {
                    string subj = Request.QueryString["subject"];
                    if (ddlSubject.Items.FindByValue(subj) != null)
                    {
                        ddlSubject.SelectedValue = subj;
                    }
                }

                BindNotes();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindNotes();
        }

        protected void btnResetFilters_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlUniversity.SelectedValue = "All";
            ddlCourse.SelectedValue = "All";
            ddlBranch.SelectedValue = "All";
            ddlSemester.SelectedValue = "0";
            ddlSubject.SelectedValue = "All";
            rblPriceRange.SelectedValue = "All";
            ddlSortBy.SelectedValue = "popular";
            BindNotes();
        }

        private void BindNotes()
        {
            string keyword = txtSearch.Text.Trim();
            string uni = ddlUniversity.SelectedValue;
            string crs = ddlCourse.SelectedValue;
            string br = ddlBranch.SelectedValue;
            int? sem = Convert.ToInt32(ddlSemester.SelectedValue) > 0 ? (int?)Convert.ToInt32(ddlSemester.SelectedValue) : null;
            string subj = ddlSubject.SelectedValue;
            string priceRange = rblPriceRange.SelectedValue;
            string sortBy = ddlSortBy.SelectedValue;

            List<Note> list = _noteRepository.GetApprovedNotes(keyword, uni, crs, br, sem, subj, priceRange, sortBy);

            litResultCount.Text = list.Count.ToString() + " note" + (list.Count == 1 ? "" : "s") + " found";

            if (list.Count > 0)
            {
                rptNotes.Visible = true;
                pnlNoNotes.Visible = false;
                rptNotes.DataSource = list;
                rptNotes.DataBind();
            }
            else
            {
                rptNotes.Visible = false;
                pnlNoNotes.Visible = true;
            }
        }
    }
}
