using System;
using System.IO;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class UploadNote : BasePage
    {
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireLogin();
            if (!IsLoggedIn)
                return;
        }

        protected void btnSubmitNote_Click(object sender, EventArgs e)
        {
            if (!IsLoggedIn)
                return;

            if (!Page.IsValid)
                return;

            if (!fuNoteFile.HasFile)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Please select a PDF file to upload.";
                return;
            }

            string ext = Path.GetExtension(fuNoteFile.FileName).ToLower();
            if (ext != ".pdf")
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Only PDF files are allowed. Please upload a valid PDF document.";
                return;
            }

            // Check file size (max 25MB)
            if (fuNoteFile.PostedFile.ContentLength > 25 * 1024 * 1024)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "File size exceeds the 25MB limit. Please upload a smaller PDF file.";
                return;
            }

            try
            {
                string uploadsFolder = Server.MapPath("~/Uploads/Notes/");
                if (!Directory.Exists(uploadsFolder))
                {
                    Directory.CreateDirectory(uploadsFolder);
                }

                string uniqueFileName = Guid.NewGuid().ToString("N") + "_" + Path.GetFileName(fuNoteFile.FileName);
                string savePath = Path.Combine(uploadsFolder, uniqueFileName);
                fuNoteFile.SaveAs(savePath);

                decimal suggestedPrice = 0;
                decimal.TryParse(txtSuggestedPrice.Text.Trim(), out suggestedPrice);

                Note note = new Note
                {
                    SellerID = CurrentUser.UserID,
                    Title = txtTitle.Text.Trim(),
                    University = ddlUniversity.SelectedValue,
                    Course = ddlCourse.SelectedValue,
                    Branch = ddlBranch.SelectedValue,
                    Semester = Convert.ToInt32(ddlSemester.SelectedValue),
                    Subject = txtSubject.Text.Trim(),
                    Description = txtDescription.Text.Trim(),
                    FilePath = uniqueFileName,
                    SuggestedPrice = suggestedPrice,
                    Status = "Pending",
                    PageCount = 65
                };

                int newNoteId = _noteRepository.AddNote(note);
                if (newNoteId > 0)
                {
                    _activityLogRepository.LogActivity("Note Submitted", CurrentUser.UserID, string.Format("Submitted '{0}' for admin review", note.Title));
                    Session["SellerSuccess"] = "Your note has been submitted successfully! It is now pending admin review.";
                    Response.Redirect("~/SellerDashboard.aspx");
                }
                else
                {
                    pnlAlert.Visible = true;
                    litMessage.Text = "Failed to save note details. Please try again.";
                }
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                litMessage.Text = "An error occurred while uploading your note: " + ex.Message;
            }
        }
    }
}
