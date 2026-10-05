<%@ Page Title="Explore Notes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Explore.aspx.cs" Inherits="NoteVerse.Explore" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header Search Banner -->
    <div style="background: linear-gradient(135deg, #f3e8ff 0%, #fae8ff 100%); padding: 2.5rem 1.5rem; text-align: center; border-bottom: 1px solid #e9d5ff;">
        <div class="container" style="padding:0;">
            <h1 style="font-size: 2.2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">Explore Notes</h1>
            <p style="color: var(--gray-500); font-size: 1rem; margin-bottom: 1.5rem;">Browse thousands of verified notes from students across India</p>

            <div class="search-box-wrap" style="margin-bottom:0;">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" Placeholder="Search subject, course, university..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnFilter_Click" style="border-radius: 9999px; padding: 0.6rem 1.8rem;" />
            </div>
        </div>
    </div>

    <div class="container">
        <div style="display: grid; grid-template-columns: 260px 1fr; gap: 2rem; align-items: start;">
            <!-- Left Sidebar Filters -->
            <aside style="background: var(--white); padding: 1.5rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem; padding-bottom: 0.75rem; border-bottom: 1px solid #f1f5f9;">
                    <h3 style="font-size: 1.05rem; font-weight: 800; color: var(--dark);">⚙️ Filters</h3>
                    <asp:LinkButton ID="btnResetFilters" runat="server" OnClick="btnResetFilters_Click" style="font-size: 0.8rem; font-weight: 700; color: var(--primary);">Reset All</asp:LinkButton>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">UNIVERSITY</label>
                    <asp:DropDownList ID="ddlUniversity" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                        <asp:ListItem Value="All">All Universities</asp:ListItem>
                        <asp:ListItem Value="Delhi University">Delhi University</asp:ListItem>
                        <asp:ListItem Value="Mumbai University">Mumbai University</asp:ListItem>
                        <asp:ListItem Value="VTU">VTU</asp:ListItem>
                        <asp:ListItem Value="Anna University">Anna University</asp:ListItem>
                        <asp:ListItem Value="IIT Madras">IIT Madras</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">COURSE</label>
                    <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                        <asp:ListItem Value="All">All Courses</asp:ListItem>
                        <asp:ListItem Value="B.Tech">B.Tech</asp:ListItem>
                        <asp:ListItem Value="B.Sc">B.Sc</asp:ListItem>
                        <asp:ListItem Value="BCA">BCA</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">BRANCH</label>
                    <asp:DropDownList ID="ddlBranch" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                        <asp:ListItem Value="All">All Branches</asp:ListItem>
                        <asp:ListItem Value="CSE">CSE</asp:ListItem>
                        <asp:ListItem Value="IT">IT</asp:ListItem>
                        <asp:ListItem Value="ECE">ECE</asp:ListItem>
                        <asp:ListItem Value="AI">AI & ML</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">SEMESTER</label>
                    <asp:DropDownList ID="ddlSemester" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                        <asp:ListItem Value="0">All Semesters</asp:ListItem>
                        <asp:ListItem Value="1">1st Semester</asp:ListItem>
                        <asp:ListItem Value="2">2nd Semester</asp:ListItem>
                        <asp:ListItem Value="3">3rd Semester</asp:ListItem>
                        <asp:ListItem Value="4">4th Semester</asp:ListItem>
                        <asp:ListItem Value="5">5th Semester</asp:ListItem>
                        <asp:ListItem Value="6">6th Semester</asp:ListItem>
                        <asp:ListItem Value="7">7th Semester</asp:ListItem>
                        <asp:ListItem Value="8">8th Semester</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">SUBJECT</label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click">
                        <asp:ListItem Value="All">All Subjects</asp:ListItem>
                        <asp:ListItem Value="DSA">DSA</asp:ListItem>
                        <asp:ListItem Value="DBMS">DBMS</asp:ListItem>
                        <asp:ListItem Value="CN">CN (Computer Networks)</asp:ListItem>
                        <asp:ListItem Value="OS">Operating Systems</asp:ListItem>
                        <asp:ListItem Value="OOP">OOP Java</asp:ListItem>
                        <asp:ListItem Value="AI/ML">AI & ML</asp:ListItem>
                        <asp:ListItem Value="Maths">Maths</asp:ListItem>
                        <asp:ListItem Value="SE">Software Engg.</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group">
                    <label class="form-label" style="font-size: 0.8rem;">PRICE RANGE</label>
                    <asp:RadioButtonList ID="rblPriceRange" runat="server" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click" Style="font-size: 0.85rem; color: var(--gray-700);">
                        <asp:ListItem Value="All" Selected="True">All Prices</asp:ListItem>
                        <asp:ListItem Value="Under50">Under &#8377;50</asp:ListItem>
                        <asp:ListItem Value="50To100">&#8377;50 – &#8377;100</asp:ListItem>
                        <asp:ListItem Value="Above100">&#8377;100+</asp:ListItem>
                    </asp:RadioButtonList>
                </div>
            </aside>

            <!-- Main Results Section -->
            <div>
                <!-- Bar displaying results count and Sort dropdown -->
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; background: var(--white); padding: 1rem 1.25rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                    <div style="font-weight: 700; color: var(--dark);">
                        <asp:Literal ID="litResultCount" runat="server" Text="0 notes found"></asp:Literal>
                    </div>
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <span style="font-size: 0.85rem; font-weight: 600; color: var(--gray-500);">Sort by:</span>
                        <asp:DropDownList ID="ddlSortBy" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="btnFilter_Click" Style="width: auto; padding: 0.4rem 0.8rem; font-size: 0.85rem;">
                            <asp:ListItem Value="popular">Most Popular</asp:ListItem>
                            <asp:ListItem Value="price_asc">Price: Low to High</asp:ListItem>
                            <asp:ListItem Value="price_desc">Price: High to Low</asp:ListItem>
                            <asp:ListItem Value="newest">Newest First</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Notes Grid -->
                <div class="cards-grid" style="margin-top: 0;">
                    <asp:Repeater ID="rptNotes" runat="server">
                        <ItemTemplate>
                            <div class="note-card">
                                <div class="note-card-banner">
                                    <svg viewBox="0 0 24 24"><path d="M18 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 4h5v8l-2.5-1.5L6 12V4z"/></svg>
                                    <span class="card-badge"><%# Convert.ToDecimal(Eval("FinalPrice")) >= 100 ? "Premium" : (Eval("TotalSales").ToString() != "0" ? "Bestseller" : "Popular") %></span>
                                </div>
                                <div class="note-card-body">
                                    <div>
                                        <span class="subject-tag"><%# Eval("Subject") %></span>
                                        <span style="font-size:0.75rem; color:var(--gray-500); margin-left:6px;"><%# Eval("Semester") %>th Sem</span>
                                    </div>
                                    <h4 class="note-title"><%# Eval("Title") %></h4>
                                    <div class="note-meta">by <%# Eval("SellerName") %> &bull; <%# Eval("University") %></div>
                                    <div class="note-card-footer">
                                        <div>
                                            <span class="rating-stars">★ <%# Convert.ToDecimal(Eval("Rating")).ToString("0.0") %></span>
                                            <span style="font-size:0.75rem; color:var(--gray-500);">(<%# Eval("TotalReviews") %>)</span>
                                        </div>
                                        <div style="display:flex; align-items:center; gap:8px;">
                                            <span class="price-tag">&#8377;<%# Convert.ToDecimal(Eval("FinalPrice")).ToString("0") %></span>
                                            <a href='<%# "NoteDetails.aspx?id=" + Eval("NoteID") %>' class="btn btn-primary btn-sm">View Note</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <asp:Panel ID="pnlNoNotes" runat="server" Visible="false" Style="text-align: center; padding: 4rem 2rem; background: var(--white); border-radius: var(--radius-lg); border: 1px solid #e2e8f0;">
                    <div style="font-size: 3rem; margin-bottom: 1rem;">🔍</div>
                    <h3 style="font-size: 1.3rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">No notes matching your criteria</h3>
                    <p style="color: var(--gray-500); font-size: 0.9rem; margin-bottom: 1.5rem;">Try adjusting your search query or clear filters to see more results.</p>
                    <asp:Button ID="btnResetEmpty" runat="server" Text="Clear All Filters" CssClass="btn btn-primary" OnClick="btnResetFilters_Click" />
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
