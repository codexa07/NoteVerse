<%@ Page Title="Note Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="NoteDetails.aspx.cs" Inherits="NoteVerse.NoteDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div style="margin-bottom: 1.5rem;">
            <a href="Explore.aspx" style="font-weight: 700; font-size: 0.9rem;">&larr; Back to Explore</a>
        </div>

        <div style="display: grid; grid-template-columns: 1fr 340px; gap: 2.5rem; align-items: start;">
            <!-- Left Main Column -->
            <div>
                <!-- Banner Image Placeholder -->
                <div style="height: 220px; background: linear-gradient(135deg, #ddd6fe 0%, #c4b5fd 100%); border-radius: var(--radius-lg); display: flex; align-items: center; justify-content: center; position: relative; margin-bottom: 1.5rem;">
                    <svg width="80" height="80" fill="#6d28d9" opacity="0.3" viewBox="0 0 24 24"><path d="M18 2H6c-1.1 0-2 .9-2 2v16c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM6 4h5v8l-2.5-1.5L6 12V4z"/></svg>
                    <span class="card-badge" style="top:20px; right:20px; font-size:0.85rem; padding:6px 14px;">Bestseller</span>
                </div>

                <div style="display: flex; gap: 8px; align-items: center; margin-bottom: 0.75rem;">
                    <span class="subject-tag" style="font-size:0.85rem;"><asp:Literal ID="litSubject" runat="server"></asp:Literal></span>
                    <span style="font-size: 0.85rem; color: var(--gray-500); font-weight: 600;"><asp:Literal ID="litSemester" runat="server"></asp:Literal>th Sem &bull; <asp:Literal ID="litUniversity" runat="server"></asp:Literal></span>
                </div>

                <h1 style="font-size: 2.2rem; font-weight: 800; color: var(--dark); margin-bottom: 0.75rem; line-height: 1.3;">
                    <asp:Literal ID="litTitle" runat="server"></asp:Literal>
                </h1>

                <div style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1.5rem;">
                    <div class="rating-stars" style="font-size: 1rem;">
                        ★ <asp:Literal ID="litRating" runat="server"></asp:Literal>
                        <span style="color: var(--gray-500); font-weight: 500;">(<asp:Literal ID="litReviews" runat="server"></asp:Literal> reviews)</span>
                    </div>
                    <span style="color: var(--gray-300);">&bull;</span>
                    <span style="font-size: 0.9rem; color: var(--gray-500); font-weight: 600;"><asp:Literal ID="litPages" runat="server"></asp:Literal> pages PDF</span>
                </div>

                <div style="background: var(--white); padding: 1.25rem; border-radius: var(--radius-md); border: 1px solid #e2e8f0; margin-bottom: 2rem;">
                    <span style="font-size: 0.85rem; color: var(--gray-500);">Seller:</span>
                    <strong style="color: var(--dark); margin-left: 6px;"><asp:Literal ID="litSeller" runat="server"></asp:Literal></strong>
                </div>

                <!-- About This Note -->
                <div style="background: #f5f3ff; padding: 1.75rem; border-radius: var(--radius-lg); border: 1px solid #ddd6fe; margin-bottom: 2.5rem;">
                    <h3 style="font-size: 1.15rem; font-weight: 800; color: var(--primary); margin-bottom: 0.75rem;">About This Note</h3>
                    <p style="color: var(--gray-700); font-size: 0.95rem; line-height: 1.7;">
                        <asp:Literal ID="litDescription" runat="server"></asp:Literal>
                    </p>
                </div>

                <!-- Table of Contents Preview -->
                <div style="background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-sm);">
                    <h3 style="font-size: 1.2rem; font-weight: 800; color: var(--dark); margin-bottom: 1.25rem;">Preview – Table of Contents</h3>

                    <div style="display: flex; flex-direction: column; gap: 0.75rem;">
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: #f8fafc; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                            <div><strong style="color: var(--primary); margin-right: 8px;">01</strong> Introduction & Core Fundamentals</div>
                            <span class="badge badge-success">Free Preview</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: #f8fafc; border-radius: var(--radius-md); border: 1px solid #e2e8f0;">
                            <div><strong style="color: var(--primary); margin-right: 8px;">02</strong> Advanced Concepts & Algorithms</div>
                            <span class="badge badge-success">Free Preview</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: #f8fafc; border-radius: var(--radius-md); border: 1px solid #e2e8f0; opacity: 0.6;">
                            <div><strong style="color: var(--gray-500); margin-right: 8px;">03</strong> Solved Exam Questions & Numericals</div>
                            <span style="font-size: 0.8rem; color: var(--gray-500); font-weight: 600;">🔒 Locked</span>
                        </div>
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.85rem 1rem; background: #f8fafc; border-radius: var(--radius-md); border: 1px solid #e2e8f0; opacity: 0.6;">
                            <div><strong style="color: var(--gray-500); margin-right: 8px;">04</strong> Previous Year Question Papers & Solutions</div>
                            <span style="font-size: 0.8rem; color: var(--gray-500); font-weight: 600;">🔒 Locked</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column Sticky Purchase Card -->
            <div style="position: sticky; top: 100px; background: var(--white); padding: 2rem; border-radius: var(--radius-lg); border: 1px solid #e2e8f0; box-shadow: var(--shadow-md);">
                <div style="margin-bottom: 1.5rem;">
                    <div style="font-size: 2.5rem; font-weight: 800; color: var(--primary);">
                        &#8377;<asp:Literal ID="litPrice" runat="server"></asp:Literal>
                    </div>
                    <div style="font-size: 0.85rem; color: var(--gray-500);">One-time purchase &bull; Instant online access</div>
                </div>

                <asp:Button ID="btnBuyNow" runat="server" Text="⚡ Buy Now" CssClass="btn btn-primary btn-full btn-lg" OnClick="btnBuyNow_Click" Style="margin-bottom: 0.75rem;" />
                <asp:Button ID="btnPreviewPages" runat="server" Text="📖 Preview Free Pages" CssClass="btn btn-outline btn-full" OnClick="btnPreviewPages_Click" CausesValidation="false" />

                <!-- PDF Preview Panel (Modal viewer when requested) -->
                <asp:Panel ID="pnlPreviewModal" runat="server" Visible="false" Style="margin-top: 1.5rem; padding: 1rem; background: #faf5ff; border: 1px solid #c084fc; border-radius: var(--radius-md);">
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 0.5rem;">
                        <strong style="font-size: 0.85rem; color: var(--primary);">PDF Online Reader Mode</strong>
                        <asp:LinkButton ID="btnClosePreview" runat="server" OnClick="btnClosePreview_Click" Style="font-size: 0.8rem; color: var(--danger); font-weight: 700;">Close</asp:LinkButton>
                    </div>
                    <div style="background: #fff; padding: 1.5rem; border-radius: var(--radius-sm); font-size: 0.85rem; height: 180px; overflow-y: auto; border: 1px solid #e9d5ff;">
                        <h4>Free Sample Chapter Preview</h4>
                        <p style="margin-top: 0.5rem; color: var(--gray-700);">
                            This note includes <strong><asp:Literal ID="litPreviewPagesCount" runat="server"></asp:Literal> pages</strong> of curated study material prepared by top university students. 
                            Purchase to unlock full access to all chapters and solved numericals.
                        </p>
                    </div>
                    <div style="font-size: 0.75rem; color: var(--gray-500); margin-top: 0.5rem; text-align: center;">
                        🔒 Protected content - Online preview mode only
                    </div>
                </asp:Panel>

                <hr style="margin: 1.75rem 0; border: 0; border-top: 1px solid #f1f5f9;" />

                <div style="display: flex; flex-direction: column; gap: 0.75rem; font-size: 0.85rem; color: var(--gray-700);">
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span>📄</span> <strong><asp:Literal ID="litFooterPages" runat="server"></asp:Literal> pages PDF</strong>
                    </div>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span>✅</span> <strong>Admin verified quality & accuracy</strong>
                    </div>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span>⚡</span> <strong>Instant access after payment</strong>
                    </div>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span>🔒</span> <strong>Secure payment process</strong>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
