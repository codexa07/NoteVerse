<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="NoteVerse.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.8rem; font-weight: 800; color: var(--dark);">Dashboard Overview</h1>
        <p style="color: var(--gray-500); font-size: 0.9rem;"><%: DateTime.Now.ToString("dddd, d MMMM yyyy") %></p>
    </div>

    <!-- Platform KPI Cards Grid -->
    <div class="kpi-grid">
        <div class="kpi-card">
            <div class="kpi-title">TOTAL STUDENTS</div>
            <div class="kpi-value"><asp:Literal ID="litStudents" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-title">TOTAL NOTES</div>
            <div class="kpi-value"><asp:Literal ID="litTotalNotes" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="kpi-card" style="border-top: 4px solid var(--warning);">
            <div class="kpi-title">PENDING APPROVALS</div>
            <div class="kpi-value" style="color: var(--warning);"><asp:Literal ID="litPendingApprovals" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-title">TOTAL ORDERS</div>
            <div class="kpi-value"><asp:Literal ID="litTotalOrders" runat="server" Text="0"></asp:Literal></div>
        </div>
        <div class="kpi-card" style="border-top: 4px solid #7e22ce;">
            <div class="kpi-title">PLATFORM EARNINGS (20%)</div>
            <div class="kpi-value" style="color: #7e22ce;">&#8377;<asp:Literal ID="litPlatformEarnings" runat="server" Text="0.00"></asp:Literal></div>
        </div>
    </div>

    <div style="display: grid; grid-template-columns: 1fr 340px; gap: 2rem; align-items: start; margin-bottom: 2rem;">
        <!-- Left: Sales Overview & Approval Status Tables (Replacing Graphs per Section 8 NO GRAPHS Rule) -->
        <div>
            <!-- Approval Breakdown Card -->
            <div style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm); margin-bottom: 2rem;">
                <h3 style="font-size: 1.1rem; font-weight: 800; color: var(--dark); margin-bottom: 1rem;">Note Moderation Summary</h3>
                <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 1rem; text-align: center;">
                    <div style="background: #dcfce7; padding: 1rem; border-radius: var(--radius-md);">
                        <div style="font-size: 0.8rem; font-weight: 700; color: #15803d;">APPROVED</div>
                        <div style="font-size: 1.5rem; font-weight: 800; color: #15803d;"><asp:Literal ID="litApprovedCount" runat="server" Text="0"></asp:Literal></div>
                    </div>
                    <div style="background: #fef3c7; padding: 1rem; border-radius: var(--radius-md);">
                        <div style="font-size: 0.8rem; font-weight: 700; color: #b45309;">PENDING</div>
                        <div style="font-size: 1.5rem; font-weight: 800; color: #b45309;"><asp:Literal ID="litPendingCount" runat="server" Text="0"></asp:Literal></div>
                    </div>
                    <div style="background: #fee2e2; padding: 1rem; border-radius: var(--radius-md);">
                        <div style="font-size: 0.8rem; font-weight: 700; color: #b91c1c;">REJECTED</div>
                        <div style="font-size: 1.5rem; font-weight: 800; color: #b91c1c;"><asp:Literal ID="litRejectedCount" runat="server" Text="0"></asp:Literal></div>
                    </div>
                </div>
            </div>

            <!-- Financial Revenue Breakdown -->
            <div style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
                <h3 style="font-size: 1.1rem; font-weight: 800; color: var(--dark); margin-bottom: 1rem;">Platform Revenue Summary</h3>
                <div style="display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 1rem; text-align: center;">
                    <div style="background: #f8fafc; padding: 1rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                        <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Gross Sales</div>
                        <div style="font-size: 1.3rem; font-weight: 800; color: var(--dark);">&#8377;<asp:Literal ID="litGrossRevenue" runat="server" Text="0.00"></asp:Literal></div>
                    </div>
                    <div style="background: #f5f3ff; padding: 1rem; border-radius: var(--radius-md); border: 1px solid #c084fc;">
                        <div style="font-size: 0.8rem; font-weight: 700; color: #7e22ce;">Admin Commission (20%)</div>
                        <div style="font-size: 1.3rem; font-weight: 800; color: #7e22ce;">&#8377;<asp:Literal ID="litCommissionSummary" runat="server" Text="0.00"></asp:Literal></div>
                    </div>
                    <div style="background: #f8fafc; padding: 1rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                        <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Seller Payouts (80%)</div>
                        <div style="font-size: 1.3rem; font-weight: 800; color: var(--success);">&#8377;<asp:Literal ID="litPayoutsSummary" runat="server" Text="0.00"></asp:Literal></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right: Recent Activity Feed -->
        <div style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                <h3 style="font-size: 1.1rem; font-weight: 800; color: var(--dark);">Recent Activity</h3>
                <a href="ActivityLogs.aspx" style="font-size: 0.8rem; font-weight: 700;">View All &rarr;</a>
            </div>

            <asp:Repeater ID="rptRecentActivity" runat="server">
                <ItemTemplate>
                    <div style="padding: 0.85rem 0; border-bottom: 1px solid #f1f5f9;">
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 4px;">
                            <span class="badge badge-info" style="font-size: 0.7rem;"><%# Eval("ActionType") %></span>
                            <span style="font-size: 0.75rem; color: var(--gray-500);"><%# Convert.ToDateTime(Eval("Timestamp")).ToString("hh:mm tt") %></span>
                        </div>
                        <div style="font-size: 0.85rem; color: var(--dark); line-height: 1.4;"><%# Eval("Details") %></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
