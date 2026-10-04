<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="NoteVerse.Admin.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="form-card" style="border-top: 5px solid #7e22ce;">
            <div style="text-align: center; margin-bottom: 2rem;">
                <div style="width: 50px; height: 50px; background: #f3e8ff; border-radius: 9999px; display: inline-flex; align-items: center; justify-content: center; margin-bottom: 1rem;">
                    <svg width="28" height="28" fill="#7e22ce" viewBox="0 0 24 24"><path d="M12 1L3 5v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V5l-9-4z"/></svg>
                </div>
                <h2 style="font-size: 1.5rem; font-weight: 800; color: var(--dark);">Admin Login</h2>
                <p style="color: var(--gray-500); font-size: 0.85rem;">Restricted access &bull; Authorised personnel only</p>
            </div>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">Email / Username *</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="admin@noteverse.in" TextMode="Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password *</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Enter admin password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="🛡️ Login to Admin Panel" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnLogin_Click" style="background: #7e22ce;" />

            <div class="alert alert-warning" style="margin-top: 1.5rem; font-size: 0.8rem; text-align: center;">
                Demo credentials: <strong>admin@noteverse.in</strong> / <strong>admin123</strong>
            </div>

            <div style="text-align: center; margin-top: 1rem; font-size: 0.85rem;">
                <a href="<%= ResolveUrl("~/Default.aspx") %>">&larr; Back to Student Marketplace</a>
            </div>
        </div>
    </div>
</asp:Content>
