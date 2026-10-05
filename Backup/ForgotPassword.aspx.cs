using System;
using System.Web.UI;
using NoteVerse.DAL;

namespace NoteVerse
{
    public partial class ForgotPassword : BasePage
    {
        private readonly UserRepository _userRepository = new UserRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtVerifyEmail.Text.Trim();
            if (_userRepository.EmailExists(email))
            {
                pnlAlert.Visible = false;
                pnlStep1.Visible = false;
                pnlStep2.Visible = true;
                litVerifiedEmail.Text = email;
                ViewState["VerifiedEmail"] = email;
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "No account registered with this email address. Please check the spelling or sign up.";
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = ViewState["VerifiedEmail"] as string;
            if (string.IsNullOrEmpty(email))
            {
                Response.Redirect("ForgotPassword.aspx");
                return;
            }

            bool success = _userRepository.ResetPassword(email, txtNewPassword.Text);
            if (success)
            {
                _activityLogRepository.LogActivity("Password Reset", null, "Password reset performed for email: " + email);
                pnlStep2.Visible = false;
                pnlSuccess.Visible = true;
                litSuccess.Text = "Your password has been updated successfully! You can now log in with your new password.";
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Failed to update password due to a system error. Please try again.";
            }
        }
    }
}
