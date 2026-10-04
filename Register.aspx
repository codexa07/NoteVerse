<%@ Page Title="Register Account" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="NoteVerse.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="form-card">
            <div style="text-align: center; margin-bottom: 2rem;">
                <div class="brand-logo" style="justify-content: center; font-size: 1.8rem; margin-bottom: 0.5rem;">
                    <svg viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5 13.18v4L12 21l7-3.82v-4L12 17l-7-3.82z"/></svg>
                    Note<span>verse</span>
                </div>
                <h2 style="font-size: 1.5rem; font-weight: 800; color: var(--dark);">Create Your Account</h2>
                <p style="color: var(--gray-500); font-size: 0.9rem;">Join thousands of students buying and selling notes</p>
            </div>

            <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
            </asp:Panel>

            <asp:ValidationSummary ID="ValSummary" runat="server" CssClass="alert alert-danger" DisplayMode="BulletList" HeaderText="Please fix the following errors:" />

            <div class="form-group">
                <label class="form-label">Full Name *</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" Placeholder="e.g. Arjun Mehta"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full Name is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Email Address *</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="student@university.edu.in" TextMode="Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email Address is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ErrorMessage="Please enter a valid email address." CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Password *</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Create a strong password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Confirm Password *</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Re-enter your password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm Password is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match." CssClass="validation-error" Display="Dynamic"></asp:CompareValidator>
            </div>

            <div class="form-group">
                <label class="form-label">University / College *</label>
                <asp:DropDownList ID="ddlUniversity" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">Select your university</asp:ListItem>
                    <asp:ListItem Value="Delhi University">Delhi University</asp:ListItem>
                    <asp:ListItem Value="Mumbai University">Mumbai University</asp:ListItem>
                    <asp:ListItem Value="VTU">VTU (Visvesvaraya Technological University)</asp:ListItem>
                    <asp:ListItem Value="Anna University">Anna University</asp:ListItem>
                    <asp:ListItem Value="IIT Madras">IIT Madras</asp:ListItem>
                    <asp:ListItem Value="Gujarat Technological University">Gujarat Technological University</asp:ListItem>
                    <asp:ListItem Value="Other">Other University</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvUniversity" runat="server" ControlToValidate="ddlUniversity" InitialValue="" ErrorMessage="Please select a University." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label class="form-label">Course *</label>
                <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control">
                    <asp:ListItem Value="">Select your course</asp:ListItem>
                    <asp:ListItem Value="B.Tech CSE">B.Tech CSE (Computer Science)</asp:ListItem>
                    <asp:ListItem Value="B.Tech IT">B.Tech IT (Information Technology)</asp:ListItem>
                    <asp:ListItem Value="B.Tech ECE">B.Tech ECE (Electronics)</asp:ListItem>
                    <asp:ListItem Value="B.Tech AI">B.Tech AI & ML</asp:ListItem>
                    <asp:ListItem Value="B.Sc Computer Science">B.Sc Computer Science</asp:ListItem>
                    <asp:ListItem Value="BCA / MCA">BCA / MCA</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCourse" runat="server" ControlToValidate="ddlCourse" InitialValue="" ErrorMessage="Please select a Course." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnRegister_Click" Style="margin-top: 1rem;" />

            <div style="text-align: center; margin-top: 1.5rem; font-size: 0.9rem; color: var(--gray-500);">
                Already have an account? <a href="Login.aspx" style="font-weight: 700;">Log in</a>
            </div>
        </div>
    </div>
</asp:Content>
