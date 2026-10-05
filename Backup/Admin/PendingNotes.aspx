<%@ Page Title="Pending Notes" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeFile="PendingNotes.aspx.cs" Inherits="NoteVerse.Admin.PendingNotes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminMainContent" runat="server">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.8rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Pending Notes – Note Approvals</h1>
        <p style="color: var(--gray-500); font-size: 0.9rem;">Review submissions, verify content, and set the final selling price</p>
    </div>

    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
        <asp:Literal ID="litMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
        <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
    </asp:Panel>

    <!-- Summary Count Pills -->
    <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 1.5rem; margin-bottom: 2rem;">
        <div style="background: #ffffff; padding: 1.25rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; text-align: center;">
            <div style="font-size: 2rem; font-weight: 800; color: var(--warning);"><asp:Literal ID="litPendingPill" runat="server" Text="0"></asp:Literal></div>
            <div style="font-size: 0.85rem; font-weight: 700; color: var(--gray-500);">PENDING REVIEW</div>
        </div>
        <div style="background: #ffffff; padding: 1.25rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; text-align: center;">
            <div style="font-size: 2rem; font-weight: 800; color: var(--success);"><asp:Literal ID="litApprovedPill" runat="server" Text="0"></asp:Literal></div>
            <div style="font-size: 0.85rem; font-weight: 700; color: var(--gray-500);">APPROVED TODAY</div>
        </div>
        <div style="background: #ffffff; padding: 1.25rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; text-align: center;">
            <div style="font-size: 2rem; font-weight: 800; color: var(--danger);"><asp:Literal ID="litRejectedPill" runat="server" Text="0"></asp:Literal></div>
            <div style="font-size: 0.85rem; font-weight: 700; color: var(--gray-500);">REJECTED</div>
        </div>
    </div>

    <!-- Pending Notes List -->
    <asp:Repeater ID="rptPendingNotes" runat="server" OnItemCommand="rptPendingNotes_ItemCommand">
        <ItemTemplate>
            <div style="background: #ffffff; padding: 1.75rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm); margin-bottom: 1.75rem;">
                <div style="display: flex; justify-content: space-between; align-items: start; margin-bottom: 1rem;">
                    <div>
                        <div style="margin-bottom: 4px;">
                            <span class="subject-tag"><%# Eval("Subject") %></span>
                            <span style="font-size: 0.8rem; color: var(--gray-500); margin-left: 6px;"><%# Eval("Semester") %>th Sem &bull; <%# Eval("University") %> &bull; <%# Eval("PageCount") %> pages</span>
                        </div>
                        <h3 style="font-size: 1.2rem; font-weight: 800; color: var(--dark);"><%# Eval("Title") %></h3>
                        <div style="font-size: 0.85rem; color: var(--gray-500); margin-top: 2px;">
                            Seller: <strong><%# Eval("SellerName") %></strong> &bull; Uploaded on <%# Convert.ToDateTime(Eval("UploadedAt")).ToString("dd MMM yyyy") %>
                        </div>
                    </div>
                    <a href='<%# "NotePricing.aspx?id=" + Eval("NoteID") %>' class="btn btn-outline btn-sm">Full Pricing Screen &rarr;</a>
                </div>

                <div style="background: #f8fafc; padding: 1rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0; margin-bottom: 1.25rem; font-size: 0.9rem; color: var(--gray-700);">
                    <%# Eval("Description") %>
                </div>

                <!-- Admin Action Controls -->
                <div style="display: grid; grid-template-columns: 200px 1fr 1fr; gap: 1rem; align-items: end; background: #faf5ff; padding: 1.25rem; border-radius: var(--radius-md); border: 1px solid #e9d5ff;">
                    <div>
                        <label class="form-label" style="font-size: 0.8rem;">SUGGESTED PRICE</label>
                        <div style="font-size: 1.1rem; font-weight: 700; color: var(--gray-700);">&#8377;<%# Convert.ToDecimal(Eval("SuggestedPrice")).ToString("0") %></div>
                    </div>

                    <div>
                        <label class="form-label" style="font-size: 0.8rem;">SET FINAL PRICE (&#8377;) *</label>
                        <asp:HiddenField ID="hfNoteID" runat="server" Value='<%# Eval("NoteID") %>' />
                        <asp:TextBox ID="txtFinalPrice" runat="server" CssClass="form-control" Text='<%# Convert.ToDecimal(Eval("SuggestedPrice")) > 0 ? Convert.ToDecimal(Eval("SuggestedPrice")).ToString("0") : "79" %>' TextMode="Number"></asp:TextBox>
                    </div>

                    <div>
                        <label class="form-label" style="font-size: 0.8rem;">OPTIONAL COMMENT</label>
                        <asp:TextBox ID="txtAdminComment" runat="server" CssClass="form-control" Placeholder="Notes for seller..."></asp:TextBox>
                    </div>
                </div>

                <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 1.25rem;">
                    <div style="font-size: 0.85rem; color: var(--gray-700);">
                        💡 <strong>Commission Preview:</strong> Seller gets 80% &bull; NoteVerse gets 20%
                    </div>
                    <div style="display: flex; gap: 10px;">
                        <asp:LinkButton ID="btnApprove" runat="server" CommandName="Approve" CommandArgument='<%# Container.ItemIndex %>' CssClass="btn btn-primary">
                            ✓ Approve & Set Price
                        </asp:LinkButton>
                        <asp:LinkButton ID="btnReject" runat="server" CommandName="Reject" CommandArgument='<%# Container.ItemIndex %>' CssClass="btn btn-outline" Style="color: var(--danger); border-color: #fecaca;">
                            ✗ Reject
                        </asp:LinkButton>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <asp:Panel ID="pnlNoPending" runat="server" Visible="false" Style="text-align: center; padding: 4rem 2rem; background: #ffffff; border-radius: var(--radius-lg); border: 1px solid #e2e8f0;">
        <div style="font-size: 3rem; margin-bottom: 1rem;">✅</div>
        <h3 style="font-size: 1.3rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">All submissions caught up!</h3>
        <p style="color: var(--gray-500); font-size: 0.9rem;">There are no notes currently waiting for admin moderation.</p>
    </asp:Panel>
</asp:Content>
