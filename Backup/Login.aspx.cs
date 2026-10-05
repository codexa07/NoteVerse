using System;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class Login : BasePage
    {
        private readonly UserRepository _userRepository = new UserRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsLoggedIn)
            {
                Response.Redirect("~/Explore.aspx");
            }

            if (!IsPostBack)
            {
                if (Session["SuccessMessage"] != null)
                {
                    pnlSuccess.Visible = true;
                    litSuccess.Text = Session["SuccessMessage"].ToString();
                    Session.Remove("SuccessMessage");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            BaseUser user = _userRepository.Authenticate(email, password);
            if (user != null)
            {
                CurrentUser = user;
                string returnUrl = Request.QueryString["ReturnUrl"];
                if (!string.IsNullOrEmpty(returnUrl))
                {
                    Response.Redirect(returnUrl);
                }
                else
                {
                    Response.Redirect(user.GetDashboardUrl());
                }
            }
            else
            {
                pnlAlert.Visible = true;
                litMessage.Text = "Invalid email address or password. Please check your credentials and try again.";
            }
        }

        protected void btnGoogle_Click(object sender, EventArgs e)
        {
            // Prototype dummy Google sign-in demo
            BaseUser user = _userRepository.Authenticate("arjun@example.com", "student123");
            if (user != null)
            {
                CurrentUser = user;
                Response.Redirect("~/Explore.aspx");
            }
        }
    }
}
