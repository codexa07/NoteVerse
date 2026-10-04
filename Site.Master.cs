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
                if (Session["User"] is BaseUser u)
                {
                    return u.FullName;
                }
                return Session["FullName"] != null ? Session["FullName"].ToString() : "User";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }
    }
}
