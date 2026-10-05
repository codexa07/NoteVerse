<%@ Page Title="Activity Logs" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="ActivityLogs.aspx.cs" Inherits="NoteVerse.Admin.ActivityLogs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.8rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Sales & Activity – Activity Logs</h1>
        <p style="color: var(--gray-500); font-size: 0.9rem;">Complete audit trail of system events, moderation, and user actions</p>
    </div>

    <div style="background: #ffffff; padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
            <h3 style="font-size: 1.25rem; font-weight: 800; color: var(--dark);">Recent Platform Activity</h3>
            <div style="display: flex; align-items: center; gap: 10px;">
                <span style="font-size: 0.85rem; font-weight: 600; color: var(--gray-500);">Filter by action:</span>
                <asp:DropDownList ID="ddlActionFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlActionFilter_SelectedIndexChanged" Style="width: auto; padding: 0.4rem 0.8rem; font-size: 0.85rem;">
                    <asp:ListItem Value="All">All Actions</asp:ListItem>
                    <asp:ListItem Value="Note Approved">Note Approved</asp:ListItem>
                    <asp:ListItem Value="Payment Received">Payment Received</asp:ListItem>
                    <asp:ListItem Value="Note Submitted">Note Submitted</asp:ListItem>
                    <asp:ListItem Value="Price Updated">Price Updated</asp:ListItem>
                    <asp:ListItem Value="Note Rejected">Note Rejected</asp:ListItem>
                    <asp:ListItem Value="User Registered">User Registered</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvActivityLogs" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No activity logs found.">
                <Columns>
                    <asp:TemplateField HeaderText="ACTION">
                        <ItemTemplate>
                            <span class="badge badge-info"><%# Eval("ActionType") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UserName" HeaderText="USER" />
                    <asp:BoundField DataField="Details" HeaderText="DETAILS" />
                    <asp:TemplateField HeaderText="DATE & TIME">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("Timestamp")).ToString("dd MMM yyyy, hh:mm tt") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
