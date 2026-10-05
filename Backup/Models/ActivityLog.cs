using System;

namespace NoteVerse.Models
{
    public class ActivityLog
    {
        public int LogID { get; set; }
        public string ActionType { get; set; }
        public int? UserID { get; set; }
        public string UserName { get; set; }
        public string Details { get; set; }
        public DateTime Timestamp { get; set; }
    }
}
