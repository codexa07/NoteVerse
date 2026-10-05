<%@ Page Title="Published Notes & Orders" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="PublishedNotes.aspx.cs" Inherits="NoteVerse.Admin.PublishedNotes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.8rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Published Notes – Orders & Earnings</h1>
        <p style="color: var(--gray-500); font-size: 0.9rem;">Financial overview, platform commission audit, and seller payout management</p>
    </div>

    <!-- Financial KPI Cards -->
    <div class="kpi-grid">
        <div class="kpi-card">
            <div class="kpi-title">TOTAL REVENUE (100%)</div>
            <div class="kpi-value">&#8377;<asp:Literal ID="litTotalRevenue" runat="server" Text="0.00"></asp:Literal></div>
        </div>
        <div class="kpi-card" style="border-top: 4px solid #7e22ce;">
            <div class="kpi-title">PLATFORM EARNINGS (20%)</div>
            <div class="kpi-value" style="color: #7e22ce;">&#8377;<asp:Literal ID="litPlatformEarnings" runat="server" Text="0.00"></asp:Literal></div>
        </div>
        <div class="kpi-card" style="border-top: 4px solid var(--success);">
            <div class="kpi-title">SELLER PAYOUTS (80%)</div>
            <div class="kpi-value" style="color: var(--success);">&#8377;<asp:Literal ID="litSellerPayouts" runat="server" Text="0.00"></asp:Literal></div>
        </div>
        <div class="kpi-card">
            <div class="kpi-title">PENDING PAYOUTS</div>
            <div class="kpi-value" style="color: var(--warning);">&#8377;0.00</div>
        </div>
    </div>

    <!-- Orders Data Section -->
    <div style="background: #ffffff; padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem;">
            <h3 style="font-size: 1.25rem; font-weight: 800; color: var(--dark);">All Customer Orders</h3>
            <div style="display: flex; gap: 8px;">
                <asp:Button ID="btnFilterAll" runat="server" Text="All Orders" CssClass="btn btn-primary btn-sm" OnClick="btnFilterStatus_Click" CommandArgument="All" />
                <asp:Button ID="btnFilterCompleted" runat="server" Text="Completed" CssClass="btn btn-outline btn-sm" OnClick="btnFilterStatus_Click" CommandArgument="Completed" />
                <asp:Button ID="btnFilterPending" runat="server" Text="Pending" CssClass="btn btn-outline btn-sm" OnClick="btnFilterStatus_Click" CommandArgument="Pending" />
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No orders found matching the filter.">
                <Columns>
                    <asp:BoundField DataField="OrderNumber" HeaderText="ORDER ID" />
                    <asp:BoundField DataField="BuyerName" HeaderText="BUYER NAME" />
                    <asp:BoundField DataField="NoteTitle" HeaderText="NOTE TITLE" />
                    <asp:TemplateField HeaderText="AMOUNT">
                        <ItemTemplate>
                            &#8377;<%# Convert.ToDecimal(Eval("Amount")).ToString("0.00") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="COMMISSION (20%)">
                        <ItemTemplate>
                            <strong style="color: #7e22ce;">&#8377;<%# Convert.ToDecimal(Eval("CommissionAmount")).ToString("0.00") %></strong>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="SELLER EARNING (80%)">
                        <ItemTemplate>
                            <strong style="color: var(--success);">&#8377;<%# Convert.ToDecimal(Eval("SellerEarning")).ToString("0.00") %></strong>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="DATE">
                        <ItemTemplate>
                            <%# Convert.ToDateTime(Eval("PurchasedAt")).ToString("dd MMM yyyy") %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="STATUS">
                        <ItemTemplate>
                            <span class="badge badge-success"><%# Eval("PaymentStatus") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
