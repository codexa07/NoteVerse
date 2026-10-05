<%@ Page Title="Secure Checkout" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Checkout.aspx.cs" Inherits="NoteVerse.Checkout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2rem 1.5rem; text-align: center; border-bottom: 1px solid #e9d5ff;">
        <h1 style="font-size: 2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Secure Checkout</h1>
        <p style="color: var(--gray-500); font-size: 0.95rem;">Complete your purchase and access your note instantly</p>
    </div>

    <div class="container">
        <div style="max-width: 960px; margin: 0 auto; display: grid; grid-template-columns: 1fr 360px; gap: 2rem; align-items: start;">
            <!-- Left Payment Method Column -->
            <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
                <h3 style="font-size: 1.2rem; font-weight: 800; color: var(--dark); margin-bottom: 1.5rem;">Select Payment Method</h3>

                <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                    <asp:Literal ID="litMessage" runat="server"></asp:Literal>
                </asp:Panel>

                <div class="form-group">
                    <asp:RadioButtonList ID="rblPaymentMethod" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rblPaymentMethod_SelectedIndexChanged" Style="width: 100%;">
                        <asp:ListItem Value="UPI" Selected="True">
                            &nbsp;<strong>UPI Payment</strong> (Google Pay, PhonePe, Paytm, BHIM)
                        </asp:ListItem>
                        <asp:ListItem Value="Card">
                            &nbsp;<strong>Credit / Debit Card</strong> (Visa, Mastercard, RuPay)
                        </asp:ListItem>
                        <asp:ListItem Value="NetBanking">
                            &nbsp;<strong>Net Banking</strong> (All major Indian banks)
                        </asp:ListItem>
                    </asp:RadioButtonList>
                </div>

                <!-- UPI Details Box -->
                <asp:Panel ID="pnlUPI" runat="server" Style="background: #f8fafc; padding: 1.25rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0; margin-top: 1rem;">
                    <div class="form-group" style="margin-bottom: 0;">
                        <label class="form-label" style="font-size: 0.85rem;">Virtual Payment Address (VPA / UPI ID)</label>
                        <asp:TextBox ID="txtUpiId" runat="server" CssClass="form-control" Placeholder="yourname@upi"></asp:TextBox>
                        <span style="font-size: 0.75rem; color: var(--gray-500); margin-top: 4px; display: block;">Simulation Mode: Any input will process a successful test transaction.</span>
                    </div>
                </asp:Panel>

                <div class="alert alert-info" style="margin-top: 2rem; font-size: 0.85rem; text-align: center;">
                    🔒 <strong>College Project Simulation</strong><br />
                    No real bank or payment gateway will be charged. Clicking <strong>Pay Now</strong> will immediately process a successful purchase.
                </div>
            </div>

            <!-- Right Order Summary Column -->
            <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-md);">
                <h3 style="font-size: 1.2rem; font-weight: 800; color: var(--dark); margin-bottom: 1.25rem;">Order Summary</h3>

                <div style="background: #f5f3ff; padding: 1rem; border-radius: var(--radius-md); border: 1px solid #ddd6fe; margin-bottom: 1.5rem; display: flex; gap: 12px; align-items: center;">
                    <div style="width: 45px; height: 45px; background: #ddd6fe; border-radius: 8px; display: flex; align-items: center; justify-content: center; flex-shrink: 0;">
                        <svg width="24" height="24" fill="#6d28d9" viewBox="0 0 24 24"><path d="M18 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 4h5v8l-2.5-1.5L6 12V4z"/></svg>
                    </div>
                    <div>
                        <strong style="font-size: 0.95rem; color: var(--dark); display: block; line-height: 1.3;">
                            <asp:Literal ID="litNoteTitle" runat="server"></asp:Literal>
                        </strong>
                        <span style="font-size: 0.8rem; color: var(--gray-500);">by <asp:Literal ID="litSellerName" runat="server"></asp:Literal> &bull; <asp:Literal ID="litPages" runat="server"></asp:Literal> pages PDF</span>
                    </div>
                </div>

                <div style="display: flex; justify-content: space-between; margin-bottom: 0.75rem; font-size: 0.9rem; color: var(--gray-700);">
                    <span>Note Price</span>
                    <strong>&#8377;<asp:Literal ID="litNotePrice" runat="server"></asp:Literal></strong>
                </div>

                <div style="display: flex; justify-content: space-between; margin-bottom: 0.75rem; font-size: 0.9rem; color: var(--gray-700);">
                    <span>Platform Fee</span>
                    <strong style="color: var(--success);">&#8377;0 (FREE)</strong>
                </div>

                <div style="display: flex; justify-content: space-between; margin-bottom: 1rem; font-size: 0.9rem; color: var(--gray-700);">
                    <span>GST (18%)</span>
                    <span style="color: var(--gray-500);">Included</span>
                </div>

                <hr style="margin: 1rem 0; border: 0; border-top: 1px solid #e2e8f0;" />

                <div style="display: flex; justify-content: space-between; margin-bottom: 1.5rem; font-size: 1.3rem; font-weight: 800; color: var(--primary);">
                    <span>Total Amount</span>
                    <span>&#8377;<asp:Literal ID="litTotalPrice" runat="server"></asp:Literal></span>
                </div>

                <asp:Button ID="btnPayNow" runat="server" Text="🔒 Pay & Unlock Note" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnPayNow_Click" />

                <div style="text-align: center; margin-top: 1rem; font-size: 0.75rem; color: var(--gray-500);">
                    🛡️ 256-bit SSL encrypted transaction &bull; Instant online access
                </div>
            </div>
        </div>
    </div>
</asp:Content>
