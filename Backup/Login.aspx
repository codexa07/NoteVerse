<%@ Page Title="Student Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="NoteVerse.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="form-card">
            <div style="text-align: center; margin-bottom: 2rem;">
                <div class="brand-logo" style="justify-content: center; font-size: 1.8rem; margin-bottom: 0.5rem;">
                    <svg viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5 13.18v4L12 21l7-3.82v-4L12 17l-7-3.82z"/></svg>
                    Note<span>verse</span>
                </div>
                <h2 style="font-size: 1.5rem; font-weight: 800; color: var(--dark);">Welcome back!</h2>
                <p style="color: var(--gray-500); font-size: 0.9rem;">Sign in to your NoteVerse account</p>
            </div>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
                <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="form-group">
                <label class="form-label">Email Address *</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="student@noteverse.in" TextMode="Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email Address is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <label class="form-label">Password *</label>
                    <a href="ForgotPassword.aspx" style="font-size: 0.85rem; font-weight: 600;">Forgot Password?</a>
                </div>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="••••••••••••"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group" style="display: flex; align-items: center; gap: 8px;">
                <asp:CheckBox ID="chkRememberMe" runat="server" />
                <label for="<%= chkRememberMe.ClientID %>" style="font-size: 0.85rem; color: var(--gray-700); cursor: pointer;">Remember me for 30 days</label>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnLogin_Click" />

            <div style="text-align: center; margin: 1.5rem 0; position: relative;">
                <hr style="border: 0; border-top: 1px solid #e2e8f0;" />
                <span style="position: absolute; top: -10px; left: 50%; transform: translateX(-50%); background: #fff; padding: 0 10px; font-size: 0.8rem; color: var(--gray-500);">or continue with</span>
            </div>

            <asp:Button ID="btnGoogle" runat="server" Text="G  Sign in with Google" CssClass="btn btn-outline btn-full" OnClick="btnGoogle_Click" CauseValidation="false" />

            <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--gray-500);">
                Don't have an account? <a href="Register.aspx" style="font-weight: 700;">Sign Up Free</a>
            </div>

            <div style="text-align: center; margin-top: 1.25rem; font-size: 0.85rem;">
                Admin? <a href="Admin/Login.aspx" style="color: var(--accent); font-weight: 700;">Go to Admin Login &rarr;</a>
            </div>
        </div>
    </div>
</asp:Content>
