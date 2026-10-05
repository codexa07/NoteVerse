<%@ Page Title="Price Management" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="NotePricing.aspx.cs" Inherits="NoteVerse.Admin.NotePricing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.8rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Note Pricing – Price Management</h1>
        <p style="color: var(--gray-500); font-size: 0.9rem;">Review pricing details and set the final price before approval</p>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <div style="max-width: 800px;">
        <!-- Note Summary Header Card -->
        <div style="background: #ffffff; padding: 1.75rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm); margin-bottom: 1.75rem;">
            <div style="margin-bottom: 6px;">
                <span class="subject-tag"><asp:Literal ID="litSubject" runat="server"></asp:Literal></span>
                <span style="font-size: 0.85rem; color: var(--gray-500); font-weight: 600;"><asp:Literal ID="litSemester" runat="server"></asp:Literal>th Sem &bull; <asp:Literal ID="litUniversity" runat="server"></asp:Literal> &bull; <asp:Literal ID="litPages" runat="server"></asp:Literal> pages</span>
            </div>
            <h2 style="font-size: 1.4rem; font-weight: 800; color: var(--dark); margin-bottom: 6px;">
                <asp:Literal ID="litTitle" runat="server"></asp:Literal>
            </h2>
            <div style="font-size: 0.9rem; color: var(--gray-500);">
                Seller: <strong><asp:Literal ID="litSeller" runat="server"></asp:Literal></strong>
            </div>
        </div>

        <!-- Pricing Form Card -->
        <div style="background: #ffffff; padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-md); margin-bottom: 1.75rem;">
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 2rem;">
                <div style="background: #f8fafc; padding: 1.25rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-size: 0.8rem; font-weight: 700; color: var(--gray-500);">SELLER SUGGESTED PRICE</div>
                    <div style="font-size: 2rem; font-weight: 800; color: var(--gray-700); margin-top: 4px;">
                        &#8377;<asp:Literal ID="litSuggestedPrice" runat="server"></asp:Literal>
                    </div>
                    <div style="font-size: 0.75rem; color: var(--gray-500);">Requested by seller</div>
                </div>

                <div style="background: #faf5ff; padding: 1.25rem; border-radius: var(--radius-md); border: 2px solid #c084fc;">
                    <label class="form-label" style="font-size: 0.8rem; color: #7e22ce;">ADMIN FINAL PRICE (&#8377;) *</label>
                    <asp:TextBox ID="txtFinalPrice" runat="server" CssClass="form-control" TextMode="Number" AutoPostBack="true" OnTextChanged="txtFinalPrice_TextChanged" Style="font-size: 1.4rem; font-weight: 800; color: #7e22ce;"></asp:TextBox>
                    <div style="font-size: 0.75rem; color: var(--gray-500); margin-top: 4px;">This is what students pay</div>
                </div>
            </div>

            <!-- Commission Breakdown -->
            <div style="background: #f8fafc; padding: 1.5rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0; margin-bottom: 2rem;">
                <h4 style="font-size: 1rem; font-weight: 800; color: var(--dark); margin-bottom: 1rem;">Commission Breakdown (80 / 20 Split)</h4>

                <div style="display: flex; justify-content: space-between; margin-bottom: 0.75rem; font-size: 0.95rem;">
                    <span>Final Selling Price (Student Pays):</span>
                    <strong>&#8377;<asp:Literal ID="litBreakdownFinal" runat="server" Text="0.00"></asp:Literal></strong>
                </div>

                <div style="display: flex; justify-content: space-between; margin-bottom: 0.75rem; font-size: 0.95rem; color: #7e22ce;">
                    <span>NoteVerse Platform Commission (20%):</span>
                    <strong>&#8377;<asp:Literal ID="litBreakdownCommission" runat="server" Text="0.00"></asp:Literal></strong>
                </div>

                <div style="display: flex; justify-content: space-between; font-size: 0.95rem; color: var(--success);">
                    <span>Seller Earning (80%):</span>
                    <strong>&#8377;<asp:Literal ID="litBreakdownSeller" runat="server" Text="0.00"></asp:Literal></strong>
                </div>
            </div>

            <div class="form-group">
                <label class="form-label">Admin Comment to Seller (Optional)</label>
                <asp:TextBox ID="txtComment" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" Placeholder="Optional reason or feedback for seller..."></asp:TextBox>
            </div>

            <div style="display: flex; gap: 1rem; margin-top: 1.5rem;">
                <asp:Button ID="btnApprove" runat="server" Text="✓ Save Price & Approve Note" CssClass="btn btn-primary btn-lg" OnClick="btnApprove_Click" Style="flex: 1;" />
                <asp:Button ID="btnReject" runat="server" Text="✗ Reject Note" CssClass="btn btn-outline btn-lg" OnClick="btnReject_Click" Style="color: var(--danger); border-color: #fecaca;" />
            </div>
        </div>
    </div>
</asp:Content>
