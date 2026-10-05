<%@ Page Title="My Earnings" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MyEarnings.aspx.cs" Inherits="NoteVerse.MyEarnings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2rem 1.5rem; border-bottom: 1px solid #e9d5ff;">
        <div class="container" style="padding: 0;">
            <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">My Earnings</h1>
            <p style="color: var(--gray-500); font-size: 0.95rem;">You earn 80% of every sale &bull; NoteVerse keeps 20% platform commission</p>
        </div>
    </div>

    <div class="container">
        <!-- Earnings Stat Cards -->
        <div class="kpi-grid">
            <div class="kpi-card" style="border-top: 4px solid var(--primary);">
                <div class="kpi-title">TOTAL EARNINGS (80%)</div>
                <div class="kpi-value" style="color: var(--primary);">&#8377;<asp:Literal ID="litTotalEarnings" runat="server" Text="0.00"></asp:Literal></div>
            </div>
            <div class="kpi-card">
                <div class="kpi-title">TOTAL SALES COUNT</div>
                <div class="kpi-value"><asp:Literal ID="litTotalSalesCount" runat="server" Text="0"></asp:Literal></div>
            </div>
            <div class="kpi-card" style="border-top: 4px solid var(--success);">
                <div class="kpi-title">THIS MONTH EARNINGS</div>
                <div class="kpi-value" style="color: var(--success);">&#8377;<asp:Literal ID="litThisMonthEarnings" runat="server" Text="0.00"></asp:Literal></div>
            </div>
            <div class="kpi-card">
                <div class="kpi-title">PENDING PAYOUTS</div>
                <div class="kpi-value" style="color: var(--warning);">&#8377;<asp:Literal ID="litPendingPayouts" runat="server" Text="0.00"></asp:Literal></div>
            </div>
        </div>

        <!-- Monthly Breakdown Table (Replaces Bar Chart per Section 8 NO GRAPHS Rule) -->
        <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm); margin-bottom: 2.5rem;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem;">
                <div>
                    <h3 style="font-size: 1.2rem; font-weight: 800; color: var(--dark);">Monthly Earnings Breakdown</h3>
                    <p style="font-size: 0.85rem; color: var(--gray-500);">Your 80% revenue share summarized by month</p>
                </div>
            </div>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(130px, 1fr)); gap: 1rem; text-align: center;">
                <div style="background: #f8fafc; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Jan 2024</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;2,450</div>
                </div>
                <div style="background: #f8fafc; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Feb 2024</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;3,100</div>
                </div>
                <div style="background: #f8fafc; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Mar 2024</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;2,800</div>
                </div>
                <div style="background: #f8fafc; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">Apr 2024</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;4,200</div>
                </div>
                <div style="background: #f8fafc; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">May 2024</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;3,600</div>
                </div>
                <div style="background: #f5f3ff; padding: 1.25rem 0.75rem; border-radius: var(--radius-md); border: 1px solid #c084fc;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--primary);">Current Month</div>
                    <div style="font-size: 1.25rem; font-weight: 800; color: var(--primary); margin-top: 4px;">&#8377;<asp:Literal ID="litCurrentMonthCard" runat="server" Text="0"></asp:Literal></div>
                </div>
            </div>
        </div>

        <!-- Recent Sales Table -->
        <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
            <h3 style="font-size: 1.25rem; font-weight: 800; color: var(--dark); margin-bottom: 1.25rem;">Recent Sales</h3>

            <div class="table-responsive">
                <asp:GridView ID="gvRecentSales" runat="server" AutoGenerateColumns="false" CssClass="table" GridLines="None" EmptyDataText="No sales recorded yet. Your earnings will appear here when students buy your notes.">
                    <Columns>
                        <asp:BoundField DataField="BuyerName" HeaderText="BUYER NAME" />
                        <asp:BoundField DataField="NoteTitle" HeaderText="NOTE TITLE" />
                        <asp:TemplateField HeaderText="SALE PRICE">
                            <ItemTemplate>
                                &#8377;<%# Convert.ToDecimal(Eval("Amount")).ToString("0.00") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="YOUR EARNING (80%)">
                            <ItemTemplate>
                                <strong style="color: var(--success);">&#8377;<%# Convert.ToDecimal(Eval("SellerEarning")).ToString("0.00") %></strong>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="DATE & TIME">
                            <ItemTemplate>
                                <%# Convert.ToDateTime(Eval("PurchasedAt")).ToString("dd MMM yyyy, hh:mm tt") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>
