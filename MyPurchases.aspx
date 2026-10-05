<%@ Page Title="My Purchases" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MyPurchases.aspx.cs" Inherits="NoteVerse.MyPurchases" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2rem 1.5rem; text-align: center; border-bottom: 1px solid #e9d5ff;">
        <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">My Purchases</h1>
        <p style="color: var(--gray-500); font-size: 0.95rem;">Library of your bought notes, ready for online reading</p>
    </div>

    <div class="container">
        <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success" Style="max-width: 900px; margin: 0 auto 1.5rem;">
            🎉 <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
        </asp:Panel>

        <div style="max-width: 900px; margin: 0 auto;">
            <asp:Repeater ID="rptPurchases" runat="server" OnItemCommand="rptPurchases_ItemCommand">
                <ItemTemplate>
                    <div style="background: var(--white); padding: 1.5rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm); margin-bottom: 1.25rem; display: flex; align-items: center; justify-content: space-between; gap: 1.5rem;">
                        <div style="display: flex; gap: 1.25rem; align-items: center;">
                            <div style="width: 50px; height: 50px; background: #ede9fe; border-radius: 12px; display: flex; align-items: center; justify-content: center; flex-shrink: 0;">
                                <svg width="28" height="28" fill="#6d28d9" viewBox="0 0 24 24"><path d="M18 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 4h5v8l-2.5-1.5L6 12V4z"/></svg>
                            </div>
                            <div>
                                <h4 style="font-size: 1.05rem; font-weight: 800; color: var(--dark); margin-bottom: 4px;"><%# Eval("NoteTitle") %></h4>
                                <div style="font-size: 0.85rem; color: var(--gray-500);">
                                    Order #<%# Eval("OrderNumber") %> &bull; Purchased on <%# Convert.ToDateTime(Eval("PurchasedAt")).ToString("dd MMM yyyy") %> &bull; <strong>&#8377;<%# Convert.ToDecimal(Eval("Amount")).ToString("0") %></strong>
                                </div>
                            </div>
                        </div>

                        <div style="display: flex; align-items: center; gap: 10px;">
                            <asp:LinkButton ID="btnViewNote" runat="server" CommandName="ViewNote" CommandArgument='<%# Eval("NoteID") %>' CssClass="btn btn-outline btn-sm">
                                👁️ View / Read Note
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoPurchases" runat="server" Visible="false" Style="text-align: center; padding: 4rem 2rem; background: var(--white); border-radius: var(--radius-lg); border: 1px solid #e2e8f0;">
                <div style="font-size: 3rem; margin-bottom: 1rem;">📚</div>
                <h3 style="font-size: 1.3rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">No purchases yet</h3>
                <p style="color: var(--gray-500); font-size: 0.9rem; margin-bottom: 1.5rem;">Explore our marketplace to find study notes for your courses.</p>
                <a href="Explore.aspx" class="btn btn-primary">Browse Marketplace</a>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
