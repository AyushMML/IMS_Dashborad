using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DesignDashboard2
{
    public partial class DesignPart2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Inventory numbers
            lblPhysicalStock.Text = "400";
            lblStockAlloted.Text = "60";
            lblCSRStock.Text = "40";
            lblRNRStock.Text = "50";
            lblTotalInward.Text = "120";
            lblTotalOutward.Text = "80";

            tblPhysicalStock.Text = "400";
            tblStockAlloted.Text = "60";
            tblCSRStock.Text = "40";
            tblRNRStock.Text = "50";

            // Sale inventory numbers
            lblMobiles.Text = "250";
            lblLaptops.Text = "120";
            lblTablets.Text = "80";
            lblAccessories.Text = "300";
            lblTVs.Text = "90";
            lblCameras.Text = "45";
            lblGaming.Text = "65";
            lblAppliances.Text = "70";
            lblFurniture.Text = "40";
            lblClothing.Text = "200";
            lblShoes.Text = "150";
            lblJewelry.Text = "35";
            lblBooks.Text = "500";
            lblGroceries.Text = "350";
            //lblCosmetics.Text = "180";
            lblSports.Text = "95";
            //lblToys.Text = "60";
            lblAutomobile.Text = "45";



            // Sphere Values

            lblFTDBack.Text = "10304";
            lblMTDBack.Text = "324797";
            lblYTDBack.Text = "47923874";
        }
    }
}