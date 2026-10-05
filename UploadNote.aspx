<%@ Page Title="Upload Notes (Sell)" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="UploadNote.aspx.cs" Inherits="NoteVerse.UploadNote" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2rem 1.5rem; text-align: center; border-bottom: 1px solid #e9d5ff;">
        <h1 style="font-size: 2.2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">Upload Your Notes</h1>
        <p style="color: var(--gray-500); font-size: 1rem;">Share your knowledge and earn 80% of every sale</p>
    </div>

    <div class="container">
        <div style="max-width: 750px; margin: 0 auto;">
            <!-- Admin Review Required Banner -->
            <div class="alert alert-warning" style="display: flex; gap: 12px; align-items: start; margin-bottom: 2rem;">
                <span style="font-size: 1.5rem;">⚠️</span>
                <div>
                    <strong style="display: block; margin-bottom: 2px;">Admin Review Required</strong>
                    <span style="font-size: 0.85rem;">Every note is verified by our admin team for quality and accuracy. The admin sets the final price. You earn 80% of the final price upon approval.</span>
                </div>
            </div>

            <div class="form-card" style="max-width: 100%; margin: 0;">
                <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger">
                    <asp:Literal ID="litMessage" runat="server"></asp:Literal>
                </asp:Panel>

                <asp:ValidationSummary ID="ValSummary" runat="server" CssClass="alert alert-danger" DisplayMode="BulletList" HeaderText="Please fix the following validation errors:" />

                <div class="form-group">
                    <label class="form-label">Note Title *</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" Placeholder="e.g. Data Structures Complete Notes - 3rd Sem B.Tech"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" ErrorMessage="Note Title is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label class="form-label">University *</label>
                        <asp:DropDownList ID="ddlUniversity" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select University</asp:ListItem>
                            <asp:ListItem Value="Delhi University">Delhi University</asp:ListItem>
                            <asp:ListItem Value="Mumbai University">Mumbai University</asp:ListItem>
                            <asp:ListItem Value="VTU">VTU</asp:ListItem>
                            <asp:ListItem Value="Anna University">Anna University</asp:ListItem>
                            <asp:ListItem Value="IIT Madras">IIT Madras</asp:ListItem>
                            <asp:ListItem Value="Gujarat Technological University">Gujarat Technological University</asp:ListItem>
                            <asp:ListItem Value="Other">Other University</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvUniversity" runat="server" ControlToValidate="ddlUniversity" InitialValue="" ErrorMessage="University is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Course *</label>
                        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Course</asp:ListItem>
                            <asp:ListItem Value="B.Tech">B.Tech</asp:ListItem>
                            <asp:ListItem Value="B.Sc">B.Sc</asp:ListItem>
                            <asp:ListItem Value="BCA">BCA</asp:ListItem>
                            <asp:ListItem Value="MCA">MCA</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvCourse" runat="server" ControlToValidate="ddlCourse" InitialValue="" ErrorMessage="Course is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label class="form-label">Branch *</label>
                        <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Branch</asp:ListItem>
                            <asp:ListItem Value="CSE">CSE</asp:ListItem>
                            <asp:ListItem Value="IT">IT</asp:ListItem>
                            <asp:ListItem Value="ECE">ECE</asp:ListItem>
                            <asp:ListItem Value="AI">AI & ML</asp:ListItem>
                            <asp:ListItem Value="General">General</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvBranch" runat="server" ControlToValidate="ddlBranch" InitialValue="" ErrorMessage="Branch is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Semester *</label>
                        <asp:DropDownList ID="ddlSemester" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select Semester</asp:ListItem>
                            <asp:ListItem Value="1">1st Semester</asp:ListItem>
                            <asp:ListItem Value="2">2nd Semester</asp:ListItem>
                            <asp:ListItem Value="3">3rd Semester</asp:ListItem>
                            <asp:ListItem Value="4">4th Semester</asp:ListItem>
                            <asp:ListItem Value="5">5th Semester</asp:ListItem>
                            <asp:ListItem Value="6">6th Semester</asp:ListItem>
                            <asp:ListItem Value="7">7th Semester</asp:ListItem>
                            <asp:ListItem Value="8">8th Semester</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvSemester" runat="server" ControlToValidate="ddlSemester" InitialValue="" ErrorMessage="Semester is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label">Subject *</label>
                    <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" Placeholder="e.g. Data Structures & Algorithms"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server" ControlToValidate="txtSubject" ErrorMessage="Subject is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Description *</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" Placeholder="Describe what topics are covered, exam relevance, handwritten/typed..."></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" ErrorMessage="Description is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- PDF File Upload Box -->
                <div class="form-group">
                    <label class="form-label">Upload Note PDF File *</label>
                    <div style="border: 2px dashed #cbd5e1; padding: 2rem; border-radius: var(--radius-md); text-align: center; background: #f8fafc;">
                        <svg width="40" height="40" fill="#94a3b8" viewBox="0 0 24 24" style="margin-bottom:0.5rem;"><path d="M9 16h6v-6h4l-7-7-7 7h4zm-4 2h14v2H5z"/></svg>
                        <div style="font-weight:700; margin-bottom:0.25rem;">Select your PDF file</div>
                        <div style="font-size:0.8rem; color:var(--gray-500); margin-bottom:1rem;">Max file size: 25 MB &bull; PDF format only</div>
                        <asp:FileUpload ID="fuNoteFile" runat="server" CssClass="form-control" Style="max-width: 350px; margin: 0 auto;" />
                    </div>
                    <asp:RequiredFieldValidator ID="rfvFile" runat="server" ControlToValidate="fuNoteFile" ErrorMessage="Please select a PDF file to upload." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="form-group">
                    <label class="form-label">Your Suggested Price (&#8377;) *</label>
                    <asp:TextBox ID="txtSuggestedPrice" runat="server" CssClass="form-control" TextMode="Number" Placeholder="e.g. 79"></asp:TextBox>
                    <span style="font-size: 0.8rem; color: var(--gray-500);">Admin may adjust the final price. You earn 80% of final price.</span>
                    <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtSuggestedPrice" ErrorMessage="Suggested Price is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtSuggestedPrice" MinimumValue="0" MaximumValue="5000" Type="Double" ErrorMessage="Price must be between &#8377;0 and &#8377;5,000." CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
                </div>

                <asp:Button ID="btnSubmitNote" runat="server" Text="📤 Submit for Admin Review" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnSubmitNote_Click" Style="margin-top: 1rem;" />
            </div>
        </div>
    </div>
</asp:Content>
