using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class Dashboard : BasePage
    {
        private readonly UserRepository _userRepository = new UserRepository();
        private readonly NoteRepository _noteRepository = new NoteRepository();
        private readonly OrderRepository _orderRepository = new OrderRepository();
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireAdmin();
            if (!IsAdmin)
                return;

            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            int studentCount = _userRepository.GetTotalStudentCount();
            litStudents.Text = studentCount.ToString();

            var noteStats = _noteRepository.GetAdminPlatformNoteStats();
            litTotalNotes.Text = noteStats.TotalNotes.ToString();
            litPendingApprovals.Text = noteStats.PendingNotes.ToString();
            litApprovedCount.Text = noteStats.ApprovedNotes.ToString();
            litPendingCount.Text = noteStats.PendingNotes.ToString();
            litRejectedCount.Text = noteStats.RejectedNotes.ToString();

            var finStats = _orderRepository.GetAdminFinancialSummary();
            litTotalOrders.Text = finStats.TotalOrdersCount.ToString();
            litPlatformEarnings.Text = finStats.PlatformEarnings.ToString("N2");
            litGrossRevenue.Text = finStats.TotalRevenue.ToString("N2");
            litCommissionSummary.Text = finStats.PlatformEarnings.ToString("N2");
            litPayoutsSummary.Text = finStats.SellerPayouts.ToString("N2");

            List<ActivityLog> recentLogs = _activityLogRepository.GetRecentLogs(null, 5);
            rptRecentActivity.DataSource = recentLogs;
            rptRecentActivity.DataBind();
        }
    }
}
