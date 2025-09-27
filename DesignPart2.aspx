<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DesignPart2.aspx.cs" Inherits="DesignDashboard2.DesignPart2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <!-- FontAwesome (for icons) -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

<style>
    body {
        background: linear-gradient(135deg, #87CEEB, #F0F8FF);
        font-family: Arial, sans-serif;
        color: #333;
    }

    .glass-effect {
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.3);
        border-radius: 15px;
        padding: 30px;
        margin-bottom: 40px;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    .section-title {
        text-align: center;
        font-size: 2.2rem;
        margin-top: 18px;
        margin-bottom: 20px;
    }

    .dashboard-container {
        width: 90%;
        max-width: 1200px;
        margin: 40px auto;
    }

    .grid-summary-container {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
    }

    .grid-container {
        display: grid;
        gap: 15px;
    }

    .grid-3x3 {
        grid-template-columns: repeat(3, 1fr);
        width: 60%;
    }

    .grid-4x4 {
        grid-template-columns: repeat(4, 1fr);
        width: 70%;
    }

    /* Card style for grids */
    .card {
        background: #fff;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        padding: 20px;
        transition: transform 0.2s ease-in-out;
        text-align: center;
    }
    .card:hover {
        transform: translateY(-5px);
    }
    .card i {
        margin-bottom: 10px;
    }
    .card-title {
        font-size: 18px;
        margin-top: 10px;
        font-weight: 600;
    }
    .card-text {
        font-size: 26px;
        font-weight: bold;
    }

    /* Data table */
    .data-table {
        width: 35%;
    }
    table {
        width: 100%;
        border-collapse: collapse;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 10px;
        overflow: hidden;
    }
    th, td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid rgba(255, 255, 255, 0.3);
    }
    th {
        font-weight: bold;
        background-color: rgba(255, 255, 255, 0.1);
    }

    /* Spheres */
    .scroll-down-section {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .sphere-container {
        display: flex;
        flex-direction: column;
        gap: 20px;
        align-items: center;
    }
    .sphere {
        width: 140px;
        height: 140px;
        perspective: 1000px;
        position: relative;
        cursor: pointer;
    }
    .sphere-front, .sphere-back {
        position: absolute;
        width: 100%;
        height: 100%;
        backface-visibility: hidden;
        display: flex;
        justify-content: center;
        align-items: center;
        border-radius: 50%;
        font-size: 1.25rem;
        font-weight: bold;
        color: saddlebrown;
        transition: transform 0.6s;
        background: radial-gradient(circle at 30% 30%, #fff, #aaa, #333);
        box-shadow: inset 0 0 20px rgba(0, 0, 0, 0.5), 0 0 10px rgba(0, 0, 0, 0.3);
    }
    .sphere-back { transform: rotateY(180deg); }
    .sphere:hover .sphere-front { transform: rotateY(-180deg); }
    .sphere:hover .sphere-back { transform: rotateY(0deg); }
    .sphere-lable{
        font-size:1.25rem;
        font-weight:bold;
        margin-bottom:5px;
    }

    /* Bar graph */
    .bar-graph-container {
        display: flex;
        justify-content: space-around;
        align-items: flex-end;
        height: 300px; 
        padding: 20px;
        border-radius: 15px;
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(10px);
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        gap: 20px;
    }
    .bar-wrapper {
        display: flex;
        flex-direction: column;
        justify-content: flex-end;
        align-items: center;
        height: 100%; 
        width: 60px;
    }
    .bar {
        width: 100%;
        border-radius: 5px 5px 0 0;
        transition: height 0.3s ease;
        min-height: 5px;
        box-shadow: 0 -4px 8px rgba(0, 0, 0, 0.1);
    }
    .bar-label {
        margin-top: 6px;
        font-size: 0.7rem;
        color: #333;
        text-align: center;
        word-break: break-word;
        max-height: 2.2em;
        overflow: hidden;
        text-overflow: ellipsis;
        line-height: 1.1em;
    }
</style>

<div class="dashboard-container">

    <!-- Inventory Section -->
    <div class="summary-section glass-effect">
        <h2 class="section-title">Inventory</h2>
        <div class="grid-summary-container">

            <!-- Grid Cards -->
            <div class="grid-container grid-3x3">
                <div class="card">
                    <i class="fas fa-box fa-2x text-primary"></i>
                    <h5 class="card-title">Physical Stock</h5>
                    <asp:Label ID="lblPhysicalStock" runat="server" CssClass="card-text"></asp:Label>
                </div>
                <div class="card">
                    <i class="fas fa-truck fa-2x text-success"></i>
                    <h5 class="card-title">Stock Alloted</h5>
                    <asp:Label ID="lblStockAlloted" runat="server" CssClass="card-text"></asp:Label>
                </div>
                <div class="card">
                    <i class="fas fa-hand-holding-heart fa-2x text-danger"></i>
                    <h5 class="card-title">CSR Stock</h5>
                    <asp:Label ID="lblCSRStock" runat="server" CssClass="card-text"></asp:Label>
                </div>
                <div class="card">
                    <i class="fas fa-warehouse fa-2x text-warning"></i>
                    <h5 class="card-title">RNR Stock</h5>
                    <asp:Label ID="lblRNRStock" runat="server" CssClass="card-text"></asp:Label>
                </div>
                <div class="card">
                    <i class="fas fa-dolly-flatbed fa-2x text-info"></i>
                    <h5 class="card-title">Total Inward</h5>
                    <asp:Label ID="lblTotalInward" runat="server" CssClass="card-text"></asp:Label>
                </div>
                <div class="card">
                    <i class="fas fa-boxes-stacked fa-2x text-secondary"></i>
                    <h5 class="card-title">Total Outward</h5>
                    <asp:Label ID="lblTotalOutward" runat="server" CssClass="card-text"></asp:Label>
                </div>
            </div>

            <!-- Data Table -->
            <div class="data-table">
                <table>
                    <thead>
                        <tr>
                            <th>Inventory</th>
                            <th>In-Stock</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr><td>Physical Stock</td><td><asp:Label ID="tblPhysicalStock" runat="server"></asp:Label></td></tr>
                        <tr><td>Stock Alloted</td><td><asp:Label ID="tblStockAlloted" runat="server"></asp:Label></td></tr>
                        <tr><td>CSR Stock</td><td><asp:Label ID="tblCSRStock" runat="server"></asp:Label></td></tr>
                        <tr><td>RNR Stock</td><td><asp:Label ID="tblRNRStock" runat="server"></asp:Label></td></tr>
                    </tbody>
                </table>
            </div>

        </div>
    </div>

    <!-- Sale Inventory -->
    <div>
        <h2 class="section-title">Sale Inventory</h2>
    </div>
    <div class="scroll-down-section glass-effect">
        <div class="grid-container grid-4x4">
            <div class="card"><i class="fas fa-mobile fa-2x text-primary"></i><h5 class="card-title">Mobiles</h5><asp:Label ID="lblMobiles" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-laptop fa-2x text-success"></i><h5 class="card-title">Laptops</h5><asp:Label ID="lblLaptops" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-tablet-alt fa-2x text-warning"></i><h5 class="card-title">Tablets</h5><asp:Label ID="lblTablets" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-headphones fa-2x text-danger"></i><h5 class="card-title">Accessories</h5><asp:Label ID="lblAccessories" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-tv fa-2x text-info"></i><h5 class="card-title">TVs</h5><asp:Label ID="lblTVs" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-camera fa-2x text-secondary"></i><h5 class="card-title">Cameras</h5><asp:Label ID="lblCameras" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-gamepad fa-2x text-primary"></i><h5 class="card-title">Gaming</h5><asp:Label ID="lblGaming" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-blender fa-2x text-success"></i><h5 class="card-title">Appliances</h5><asp:Label ID="lblAppliances" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-chair fa-2x text-warning"></i><h5 class="card-title">Furniture</h5><asp:Label ID="lblFurniture" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-tshirt fa-2x text-danger"></i><h5 class="card-title">Clothing</h5><asp:Label ID="lblClothing" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-shoe-prints fa-2x text-info"></i><h5 class="card-title">Shoes</h5><asp:Label ID="lblShoes" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-ring fa-2x text-secondary"></i><h5 class="card-title">Jewelry</h5><asp:Label ID="lblJewelry" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-book fa-2x text-primary"></i><h5 class="card-title">Books</h5><asp:Label ID="lblBooks" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-apple-alt fa-2x text-success"></i><h5 class="card-title">Groceries</h5><asp:Label ID="lblGroceries" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-basketball-ball fa-2x text-warning"></i><h5 class="card-title">Sports</h5><asp:Label ID="lblSports" runat="server" CssClass="card-text"></asp:Label></div>
            <div class="card"><i class="fas fa-car fa-2x text-danger"></i><h5 class="card-title">Automobile</h5><asp:Label ID="lblAutomobile" runat="server" CssClass="card-text"></asp:Label></div>
        </div>

        <!-- Sphere Section  -->


      <%--  <div class="sphere-container">
            <div class="sphere" data-label="FTD">
                <div class="sphere-front">FTD</div>
                <div class="sphere-back">Data here</div>
            </div>
            <div class="sphere" data-label="MTD">
                <div class="sphere-front">MTD</div>
                <div class="sphere-back">Data here</div>
            </div>
            <div class="sphere" data-label="YTD">
                <div class="sphere-front">YTD</div>
                <div class="sphere-back">Data here</div>
            </div>
        </div>
    </div>--%>

        <div class="sphere-container">
        <div class="sphere">
            <div class="sphere-front">
                <div class="sphere-label">FTD</div>
                <asp:Label ID="lblFTDFront" runat="server" CssClass="sphere-value" Text=""></asp:Label>
            </div>
            <div class="sphere-back">
                <div class="sphere-label"></div>
                <asp:Label ID="lblFTDBack" runat="server" CssClass="sphere-value" Text="0"></asp:Label>
            </div>
        </div>
        <div class="sphere">
            <div class="sphere-front">
                <div class="sphere-label">MTD</div>
                <asp:Label ID="lblMTDFront" runat="server" CssClass="sphere-value" Text=""></asp:Label>
            </div>
            <div class="sphere-back">
                <div class="sphere-label"></div>
                <asp:Label ID="lblMTDBack" runat="server" CssClass="sphere-value" Text="0"></asp:Label>
            </div>
        </div>
        <div class="sphere">
            <div class="sphere-front">
                <div class="sphere-label">YTD</div>
                <asp:Label ID="lblYTDFront" runat="server" CssClass="sphere-value" Text=""></asp:Label>
            </div>
            <div class="sphere-back">
                <div class="sphere-label"></div>
                <asp:Label ID="lblYTDBack" runat="server" CssClass="sphere-value" Text="0"></asp:Label>
            </div>
        </div>
    </div>
</div>





    <!-- Bar Graph Section (unchanged) -->
    <div class="bar-graph-section glass-effect">
        <h2 class="section-title">Grid Data Visualization</h2>
        <div class="bar-graph-container">
            <div class="bar-wrapper"><div class="bar" style="height: 50%; background-color: orange;"></div><div class="bar-label">Iphone 17</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 75%; background-color: coral;"></div><div class="bar-label">Samsung S24</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 30%; background-color: tomato;"></div><div class="bar-label">Cup</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 90%; background-color: gold;"></div><div class="bar-label">Bottle</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 60%; background-color: lightyellow;"></div><div class="bar-label">Gold</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 85%; background-color: lightgreen;"></div><div class="bar-label">Scorpio S11</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 40%; background-color: mediumseagreen;"></div><div class="bar-label">Scorpio N<br>(Manvir SDE-3)</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 70%; background-color: plum;"></div><div class="bar-label">Bat</div></div>
            <div class="bar-wrapper"><div class="bar" style="height: 55%; background-color: lightpink;"></div><div class="bar-label">Trolly</div></div>
        </div>
    </div>
</div>

</asp:Content>
