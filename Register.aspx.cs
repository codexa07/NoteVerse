using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class Register : BasePage
    {
        private readonly UserRepository _userRepository = new UserRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsLoggedIn)
            {
                Response.Redirect("~/Explore.aspx");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtEmail.Text.Trim();
            if (_userRepository.EmailExists(email))
            {
                pnlAlert.Visible = true;
                litMessage.Text = "An account with this email address already exists. Please login instead.";
                return;
            }

            StudentUser newUser = new StudentUser
            {
                FullName = txtFullName.Text.Trim(),
                Email = email,
                UserRole = "Student",
                University = ddlUniversity.SelectedValue,
                Course = ddlCourse.SelectedValue
            };

            bool success = _userRepository.RegisterUser(newUser, txtPassword.Text);
            if (success)
            {
                _activityLogRepository.LogActivity("User Registered", null, string.Format("New student registered: {0} ({1})", newUser.FullName, newUser.University));
                Session["SuccessMessage"] = "Registration successful! You can now log in.";
                Response.Redirect("~/Login.aspx");
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Registration failed due to a database error. Please try again.";
            }
        }
    }
}
