<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="NoteVerse.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="form-card">
            <div style="text-align: center; margin-bottom: 2rem;">
                <div class="brand-logo" style="justify-content: center; font-size: 1.8rem; margin-bottom: 0.5rem;">
                    <svg viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5 13.18v4L12 21l7-3.82v-4L12 17l-7-3.82z"/></svg>
                    Note<span>verse</span>
                </div>
                <h2 style="font-size: 1.5rem; font-weight: 800; color: var(--dark);">Reset Your Password</h2>
                <p style="color: var(--gray-500); font-size: 0.9rem;">Verify your registered email address to set a new password</p>
            </div>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false" CssClass="alert alert-success">
                <asp:Literal ID="litSuccess" runat="server"></asp:Literal>
            </asp:Panel>

            <!-- Step 1: Email Verification -->
            <asp:Panel ID="pnlStep1" runat="server">
                <div class="form-group">
                    <label class="form-label">Registered Email Address *</label>
                    <asp:TextBox ID="txtVerifyEmail" runat="server" CssClass="form-control" Placeholder="arjun@example.com" TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvVerifyEmail" runat="server" ControlToValidate="txtVerifyEmail" ErrorMessage="Email Address is required." CssClass="validation-error" Display="Dynamic" ValidationGroup="Step1"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revVerifyEmail" runat="server" ControlToValidate="txtVerifyEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Please enter a valid email address." CssClass="validation-error" Display="Dynamic" ValidationGroup="Step1"></asp:RegularExpressionValidator>
                </div>
                <asp:Button ID="btnVerifyEmail" runat="server" Text="Verify Email" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnVerifyEmail_Click" ValidationGroup="Step1" />
            </asp:Panel>

            <!-- Step 2: New Password Input -->
            <asp:Panel ID="pnlStep2" runat="server" Visible="false">
                <div class="alert alert-info">
                    Email verified for <strong><asp:Literal ID="litVerifiedEmail" runat="server"></asp:Literal></strong>. Enter your new password below.
                </div>

                <div class="form-group">
                    <label class="form-label">New Password *</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Enter new strong password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvNewPassword" runat="server" ControlToValidate="txtNewPassword" ErrorMessage="New Password is required." CssClass="validation-error" Display="Dynamic" ValidationGroup="Step2"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Confirm New Password *</label>
                    <asp:TextBox ID="txtConfirmNewPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Re-enter new password"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvConfirmNewPassword" runat="server" ControlToValidate="txtConfirmNewPassword" ErrorMessage="Confirm New Password is required." CssClass="validation-error" Display="Dynamic" ValidationGroup="Step2"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cvNewPassword" runat="server" ControlToValidate="txtConfirmNewPassword" ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match." CssClass="validation-error" Display="Dynamic" ValidationGroup="Step2"></asp:CompareValidator>
                </div>

                <asp:Button ID="btnResetPassword" runat="server" Text="Update Password" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnResetPassword_Click" ValidationGroup="Step2" />
            </asp:Panel>

            <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem;">
                Remembered your password? <a href="Login.aspx" style="font-weight: 700;">Back to Login</a>
            </div>
        </div>
    </div>
</asp:Content>
