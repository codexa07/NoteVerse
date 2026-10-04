using System;
using System.Web.UI;
using NoteVerse.Models;

namespace NoteVerse
{
    public class BasePage : Page
    {
        public BaseUser CurrentUser
        {
            get
            {
                if (Session["User"] != null)
                {
                    return Session["User"] as BaseUser;
                }
                return null;
            }
            set
            {
                Session["User"] = value;
                if (value != null)
                {
                    Session["UserID"] = value.UserID;
                    Session["UserRole"] = value.UserRole;
                    Session["FullName"] = value.FullName;
                    Session["Email"] = value.Email;
                }
                else
                {
                    Session.Remove("UserID");
                    Session.Remove("UserRole");
                    Session.Remove("FullName");
                    Session.Remove("Email");
                }
            }
        }

        public bool IsLoggedIn
        {
            get
            {
                return CurrentUser != null;
            }
        }

        public bool IsAdmin
        {
            get
            {
                return CurrentUser != null && CurrentUser.CanAccessAdminPanel();
            }
        }

        protected void RequireLogin()
        {
            if (!IsLoggedIn)
            {
                Response.Redirect("~/Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.RawUrl), false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void RequireAdmin()
        {
            if (!IsAdmin)
            {
                Response.Redirect("~/Admin/Login.aspx?ReturnUrl=" + Server.UrlEncode(Request.RawUrl), false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }
    }
}
