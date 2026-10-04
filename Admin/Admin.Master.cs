using System;
using System.Web.UI;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class AdminMaster : MasterPage
    {
        public string AdminName
        {
            get
            {
                if (Session["User"] is BaseUser u)
                {
                    return u.FullName;
                }
                return Session["FullName"] != null ? Session["FullName"].ToString() : "Admin Personnel";
            }
        }

        public string AdminEmail
        {
            get
            {
                if (Session["User"] is BaseUser u)
                {
                    return u.Email;
                }
                return Session["Email"] != null ? Session["Email"].ToString() : "admin@noteverse.in";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null || Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                // Check if current page is Admin Login
                string currentPath = Request.AppRelativeCurrentExecutionFilePath;
                if (!currentPath.EndsWith("Login.aspx", StringComparison.OrdinalIgnoreCase))
                {
                    Response.Redirect("~/Admin/Login.aspx");
                }
            }
        }

        protected void btnAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Admin/Login.aspx");
        }
    }
}
