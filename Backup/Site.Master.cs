using System;
using System.Web.UI;
using NoteVerse.Models;

namespace NoteVerse
{
    public partial class SiteMaster : MasterPage
    {
        public bool IsLoggedIn
        {
            get
            {
                return Session["User"] != null;
            }
        }

        public string CurrentUserName
        {
            get
            {
                BaseUser u = Session["User"] as BaseUser;
                if (u != null)
                {
                    return u.FullName;
                }
                return Session["FullName"] != null ? Session["FullName"].ToString() : "User";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                bool loggedIn = IsLoggedIn;
                phUserNavMenu.Visible = loggedIn;
                phUserActions.Visible = loggedIn;
                phGuestActions.Visible = !loggedIn;

                if (loggedIn)
                {
                    litUserName.Text = CurrentUserName;
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }
    }
}
