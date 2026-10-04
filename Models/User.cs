using System;

namespace NoteVerse.Models
{
    // Abstraction: Base User class defining common user contracts
    public abstract class BaseUser
    {
        public int UserID { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public string UserRole { get; set; }
        public string University { get; set; }
        public string Course { get; set; }
        public DateTime CreatedAt { get; set; }

        public abstract bool CanAccessAdminPanel();
        public abstract string GetDashboardUrl();
    }

    // Inheritance: Student User derived from BaseUser
    public class StudentUser : BaseUser
    {
        public override bool CanAccessAdminPanel()
        {
            return false;
        }

        public override string GetDashboardUrl()
        {
            return "~/SellerDashboard.aspx";
        }
    }

    // Inheritance: Admin User derived from BaseUser
    public class AdminUser : BaseUser
    {
        public override bool CanAccessAdminPanel()
        {
            return true;
        }

        public override string GetDashboardUrl()
        {
            return "~/Admin/Dashboard.aspx";
        }
    }
}
