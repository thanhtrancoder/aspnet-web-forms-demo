<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Johnny._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main class="dashboard">

        <section class="hero-card">
            <div>
                <h1>Welcome back</h1>
                <p>
                    Manage your projects, monitor statistics, and keep track of your
                    latest activity from one place.
                </p>

                <div class="hero-actions">
                    <asp:Button
                        ID="btnCreate"
                        runat="server"
                        CssClass="btn btn-primary"
                        Text="New Project" />

                    <asp:Button
                        ID="btnReport"
                        runat="server"
                        CssClass="btn btn-outline"
                        Text="View Reports" />
                </div>
            </div>

            <div class="summary-card">
                <span>Total Revenue</span>
                <h2>$148,920</h2>
                <small>▲ 18.4% this month</small>
            </div>
        </section>

        <section class="stats-grid">

            <div class="stat-card">
                <h3>Users</h3>
                <strong>12,486</strong>
                <span>+624 today</span>
            </div>

            <div class="stat-card">
                <h3>Orders</h3>
                <strong>2,143</strong>
                <span>96 pending</span>
            </div>

            <div class="stat-card">
                <h3>Tickets</h3>
                <strong>42</strong>
                <span>8 high priority</span>
            </div>

            <div class="stat-card">
                <h3>Servers</h3>
                <strong>99.98%</strong>
                <span>All systems operational</span>
            </div>

        </section>

        <section class="content-grid">

            <article class="panel">
                <div class="panel-header">
                    <h2>Recent Activity</h2>

                    <asp:Button
                        ID="btnRefresh"
                        runat="server"
                        CssClass="btn-icon"
                        Text="Refresh" />
                </div>

                <asp:GridView
                    ID="gvActivity"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table">

                    <Columns>
                        <asp:BoundField DataField="User" HeaderText="User" />
                        <asp:BoundField DataField="Action" HeaderText="Action" />
                        <asp:BoundField DataField="Date" HeaderText="Date" />
                    </Columns>

                </asp:GridView>
            </article>

            <aside class="panel">

                <h2>Quick Actions</h2>

                <asp:Button
                    ID="btnImport"
                    runat="server"
                    CssClass="action-btn"
                    Text="Import CSV" />

                <asp:Button
                    ID="btnExport"
                    runat="server"
                    CssClass="action-btn"
                    Text="Export Excel" />

                <asp:Button
                    ID="btnSettings"
                    runat="server"
                    CssClass="action-btn"
                    Text="System Settings" />

            </aside>

        </section>

    </main>

</asp:Content>
