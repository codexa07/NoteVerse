<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="NoteVerse.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="badge-tag">
            <span>⚡</span> India's #1 Student Notes Marketplace
        </div>
        <h1 class="hero-title">
            Your notes. Your knowledge.<br />
            <span>Your marketplace.</span>
        </h1>
        <p class="hero-subtitle">
            Buy and sell high-quality college notes. Verified by admins, trusted by thousands of students across India.
        </p>

        <!-- Search Bar -->
        <div class="search-box-wrap">
            <asp:TextBox ID="txtSearchHero" runat="server" CssClass="search-input" Placeholder="Search by subject, course, university..."></asp:TextBox>
            <asp:Button ID="btnSearchHero" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearchHero_Click" style="border-radius: 9999px; padding: 0.6rem 1.8rem;" />
        </div>

        <div style="display: flex; gap: 1rem; justify-content: center; margin-top: 1.5rem;">
            <a href="Explore.aspx" class="btn btn-primary btn-lg">🔍 Explore Notes</a>
            <a href="UploadNote.aspx" class="btn btn-outline btn-lg">📤 Upload Notes</a>
        </div>
    </section>

    <div class="container">
        <!-- Trust Stats Bar -->
        <div class="stats-bar">
            <div class="stat-item">
                <div class="stat-number">12,400+</div>
                <div class="stat-label">Active Students</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">3,800+</div>
                <div class="stat-label">Verified Notes</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">280+</div>
                <div class="stat-label">Universities</div>
            </div>
            <div class="stat-item">
                <div class="stat-number">&#8377;18L+</div>
                <div class="stat-label">Paid to Sellers (80%)</div>
            </div>
        </div>

        <!-- Popular Subjects Quick Filter Chips -->
        <section style="margin-top: 3.5rem;">
            <h3 style="font-size: 1.3rem; font-weight: 800; color: var(--dark); margin-bottom: 0.25rem;">Popular Subjects</h3>
            <p style="color: var(--gray-500); font-size: 0.9rem; margin-bottom: 1.25rem;">Find notes for your most important papers</p>

            <div style="display: flex; flex-wrap: wrap; gap: 0.75rem;">
                <a href="Explore.aspx?subject=DSA" class="btn btn-outline btn-sm">Data Structures</a>
                <a href="Explore.aspx?subject=DBMS" class="btn btn-outline btn-sm">DBMS</a>
                <a href="Explore.aspx?subject=CN" class="btn btn-outline btn-sm">Computer Networks</a>
                <a href="Explore.aspx?subject=OS" class="btn btn-outline btn-sm">Operating Systems</a>
                <a href="Explore.aspx?subject=OOP" class="btn btn-outline btn-sm">OOP with Java</a>
                <a href="Explore.aspx?subject=AI/ML" class="btn btn-outline btn-sm">AI / ML</a>
                <a href="Explore.aspx?subject=Maths" class="btn btn-outline btn-sm">Maths</a>
                <a href="Explore.aspx?subject=SE" class="btn btn-outline btn-sm">Software Engg.</a>
            </div>
        </section>

        <!-- Popular Notes Grid -->
        <section style="margin-top: 3.5rem;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.25rem;">
                <div>
                    <h3 style="font-size: 1.4rem; font-weight: 800; color: var(--dark);">Popular Notes</h3>
                    <p style="color: var(--gray-500); font-size: 0.9rem;">Most downloaded by students this month</p>
                </div>
                <a href="Explore.aspx" style="font-weight: 700;">View all &rarr;</a>
            </div>

            <div class="cards-grid">
                <asp:Repeater ID="rptPopularNotes" runat="server">
                    <ItemTemplate>
                        <div class="note-card">
                            <div class="note-card-banner">
                                <svg viewBox="0 0 24 24"><path d="M18 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 4h5v8l-2.5-1.5L6 12V4z"/></svg>
                                <span class="card-badge"><%# Eval("TotalSales").ToString() != "0" ? "Bestseller" : "Top Rated" %></span>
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
                                    <div style="display:flex; align-items:center; gap:10px;">
                                        <span class="price-tag">&#8377;<%# Convert.ToDecimal(Eval("FinalPrice")).ToString("0") %></span>
                                        <a href='<%# "NoteDetails.aspx?id=" + Eval("NoteID") %>' class="btn btn-primary btn-sm">View Note</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- How NoteVerse Works -->
        <section style="margin-top: 4rem; padding: 3rem 2rem; background: var(--white); border-radius: var(--radius-lg); border: 1px solid #e2e8f0; text-align: center;">
            <h3 style="font-size: 1.6rem; font-weight: 800; color: var(--dark); margin-bottom: 0.5rem;">How NoteVerse Works</h3>
            <p style="color: var(--gray-500); font-size: 0.95rem; margin-bottom: 2.5rem;">Simple, transparent, and trusted academic marketplace</p>

            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 2rem;">
                <div style="padding: 1.5rem; background: #f8fafc; border-radius: var(--radius-md);">
                    <div style="font-size: 2.5rem; font-weight: 800; color: var(--primary); margin-bottom: 0.5rem;">01</div>
                    <h4 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 0.5rem;">Upload Your Notes</h4>
                    <p style="font-size: 0.85rem; color: var(--gray-500);">Submit your handwritten or typed notes as PDF. Our admin team verifies quality and sets the final price.</p>
                </div>
                <div style="padding: 1.5rem; background: #f8fafc; border-radius: var(--radius-md);">
                    <div style="font-size: 2.5rem; font-weight: 800; color: var(--primary); margin-bottom: 0.5rem;">02</div>
                    <h4 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 0.5rem;">Admin Verification</h4>
                    <p style="font-size: 0.85rem; color: var(--gray-500);">Every note is reviewed for accuracy, completeness, and originality before going live on the marketplace.</p>
                </div>
                <div style="padding: 1.5rem; background: #f8fafc; border-radius: var(--radius-md);">
                    <div style="font-size: 2.5rem; font-weight: 800; color: var(--primary); margin-bottom: 0.5rem;">03</div>
                    <h4 style="font-size: 1.1rem; font-weight: 700; margin-bottom: 0.5rem;">Earn 80% Revenue</h4>
                    <p style="font-size: 0.85rem; color: var(--gray-500);">You earn 80% of every sale. NoteVerse keeps 20% as platform commission. Earnings credited instantly.</p>
                </div>
            </div>
        </section>

        <!-- Join CTA Banner -->
        <section style="margin: 4rem 0; padding: 3.5rem 2rem; background: linear-gradient(135deg, #5b21b6 0%, #4c1d95 100%); border-radius: var(--radius-lg); color: #fff; text-align: center;">
            <h3 style="font-size: 2rem; font-weight: 800; margin-bottom: 0.75rem;">Join 12,000+ students on NoteVerse</h3>
            <p style="font-size: 1.05rem; opacity: 0.9; margin-bottom: 2rem;">Create a free account to buy, sell, and preview verified notes.</p>
            <div style="display: flex; gap: 1rem; justify-content: center;">
                <a href="Register.aspx" class="btn btn-accent btn-lg">Create Free Account</a>
                <a href="Login.aspx" class="btn btn-outline btn-lg" style="color:#fff !important; border-color:#fff;">Log In</a>
            </div>
        </section>
    </div>
</asp:Content>
