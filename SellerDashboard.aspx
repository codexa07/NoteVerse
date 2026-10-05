<%@ Page Title="Seller Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="SellerDashboard.aspx.cs" Inherits="NoteVerse.SellerDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2rem 1.5rem; border-bottom: 1px solid #e9d5ff;">
        <div class="container" style="padding: 0; display: flex; justify-content: space-between; align-items: center;">
            <div>
                <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Seller Dashboard</h1>
                <p style="color: var(--gray-500); font-size: 0.95rem;">Welcome back, <asp:Literal ID="litSellerName" runat="server"></asp:Literal></p>
            </div>
            <a href="UploadNote.aspx" class="btn btn-primary">+ Upload New Note</a>
        </div>
    </div>

    <div class="container">
        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
            🎉 <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
        </asp:Panel>

        <!-- KPI Cards Grid (4 Equal Statistic Cards in 1 Horizontal Row) -->
        <div class="kpi-grid" style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 1.25rem; margin-bottom: 2.5rem; width: 100%;">
            <div class="kpi-card" style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg, 16px); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm, 0 1px 3px rgba(0,0,0,0.08)); display: flex; flex-direction: column; justify-content: center;">
                <div class="kpi-title" style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500, #64748b); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 0.5rem;">Total Notes</div>
                <div class="kpi-value" style="font-size: 2.25rem; font-weight: 800; color: var(--dark, #0f172a); line-height: 1.1;"><asp:Literal ID="litTotalNotes" runat="server" Text="0"></asp:Literal></div>
            </div>
            <div class="kpi-card" style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg, 16px); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm, 0 1px 3px rgba(0,0,0,0.08)); display: flex; flex-direction: column; justify-content: center;">
                <div class="kpi-title" style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500, #64748b); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 0.5rem;">Approved</div>
                <div class="kpi-value" style="font-size: 2.25rem; font-weight: 800; color: var(--success, #10b981); line-height: 1.1;"><asp:Literal ID="litApprovedNotes" runat="server" Text="0"></asp:Literal></div>
            </div>
            <div class="kpi-card" style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg, 16px); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm, 0 1px 3px rgba(0,0,0,0.08)); display: flex; flex-direction: column; justify-content: center;">
                <div class="kpi-title" style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500, #64748b); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 0.5rem;">Pending Review</div>
                <div class="kpi-value" style="font-size: 2.25rem; font-weight: 800; color: var(--warning, #f59e0b); line-height: 1.1;"><asp:Literal ID="litPendingNotes" runat="server" Text="0"></asp:Literal></div>
            </div>
            <div class="kpi-card" style="background: #ffffff; padding: 1.5rem; border-radius: var(--radius-lg, 16px); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm, 0 1px 3px rgba(0,0,0,0.08)); display: flex; flex-direction: column; justify-content: center;">
                <div class="kpi-title" style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500, #64748b); text-transform: uppercase; letter-spacing: 0.05em; margin-bottom: 0.5rem;">Total Sales</div>
                <div class="kpi-value" style="font-size: 2.25rem; font-weight: 800; color: var(--primary, #5b21b6); line-height: 1.1;"><asp:Literal ID="litTotalSales" runat="server" Text="0"></asp:Literal></div>
            </div>
        </div>

        <!-- Highlighted Total Earnings Banner -->
        <div style="background: linear-gradient(135deg, #5b21b6 0%, #4c1d95 100%); padding: 2rem; border-radius: var(--radius-lg); color: #fff; display: flex; justify-content: space-between; align-items: center; margin-bottom: 2.5rem; box-shadow: var(--shadow-md);">
            <div>
                <span style="font-size: 0.9rem; opacity: 0.9; font-weight: 600;">Total Earnings (80% share of sales)</span>
                <div style="font-size: 2.5rem; font-weight: 800; margin-top: 4px;">
                    &#8377;<asp:Literal ID="litTotalEarnings" runat="server" Text="0.00"></asp:Literal>
                </div>
            </div>
            <a href="MyEarnings.aspx" class="btn btn-accent btn-lg">View Details &rarr;</a>
        </div>

        <!-- My Uploaded Notes Table -->
        <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
            <h3 style="font-size: 1.25rem; font-weight: 800; color: var(--dark); margin-bottom: 1.25rem;">My Uploaded Notes</h3>

            <div class="table-responsive">
                <asp:GridView ID="gvUploadedNotes" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No notes uploaded yet. Click 'Upload New Note' to start selling!" OnRowCommand="gvUploadedNotes_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="NOTE TITLE">
                            <ItemTemplate>
                                <strong><%# Eval("Title") %></strong><br />
                                <span style="font-size:0.75rem; color:var(--gray-500);"><%# Eval("Semester") %>th Sem &bull; <%# Eval("University") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="SUBJECT">
                            <ItemTemplate>
                                <span class="subject-tag"><%# Eval("Subject") %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="STATUS">
                            <ItemTemplate>
                                <span class='<%# "badge " + (Eval("Status").ToString() == "Approved" ? "badge-success" : (Eval("Status").ToString() == "Pending" ? "badge-warning" : "badge-danger")) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="FINAL PRICE">
                            <ItemTemplate>
                                <%# Convert.ToDecimal(Eval("FinalPrice")) > 0 ? "&#8377;" + Convert.ToDecimal(Eval("FinalPrice")).ToString("0.00") : "&#8377;" + Convert.ToDecimal(Eval("SuggestedPrice")).ToString("0.00") + " (Pending)" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="SALES">
                            <ItemTemplate>
                                <%# Eval("TotalSales") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="EARNINGS (80%)">
                            <ItemTemplate>
                                <strong>&#8377;<%# (Convert.ToDecimal(Eval("FinalPrice")) * Convert.ToInt32(Eval("TotalSales")) * 0.80m).ToString("0.00") %></strong>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ACTION">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteNote" CommandArgument='<%# Eval("NoteID") %>' OnClientClick="return confirm('Are you sure you want to delete this note?');" CssClass="btn btn-outline btn-sm" Style="color:var(--danger); border-color:#fca5a5;">
                                    🗑️ Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
