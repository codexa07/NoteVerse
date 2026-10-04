using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class Login : BasePage
    {
        private readonly UserRepository _userRepository = new UserRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsAdmin)
            {
                Response.Redirect("~/Admin/Dashboard.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            BaseUser user = _userRepository.Authenticate(email, password);
            if (user != null && user.CanAccessAdminPanel())
            {
                CurrentUser = user;
                _activityLogRepository.LogActivity("Admin Login", user.UserID, "Admin logged in: " + user.Email);
                Response.Redirect("~/Admin/Dashboard.aspx");
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Access Denied. Invalid admin credentials or user is not authorized for Admin Panel.";
            }
        }
    }
}
