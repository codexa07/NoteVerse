using System;
using System.Collections.Generic;
using System.Web.UI;
using NoteVerse.DAL;
using NoteVerse.Models;

namespace NoteVerse.Admin
{
    public partial class ActivityLogs : BasePage
    {
        private readonly ActivityLogRepository _activityLogRepository = new ActivityLogRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            RequireAdmin();
            if (!IsAdmin)
                return;

            if (!IsPostBack)
            {
                BindLogs();
            }
        }

        protected void ddlActionFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindLogs();
        }

        private void BindLogs()
        {
            string filter = ddlActionFilter.SelectedValue;
            List<ActivityLog> list = _activityLogRepository.GetRecentLogs(filter, 100);
            gvActivityLogs.DataSource = list;
            gvActivityLogs.DataBind();
        }
    }
}
