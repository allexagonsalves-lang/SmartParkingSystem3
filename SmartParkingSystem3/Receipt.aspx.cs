using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SmartParkingSystem3
{
    public partial class Receipt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                lblSlot.Text = Session["SlotId"]?.ToString();
                lblDate.Text = Session["BookingDate"]?.ToString();
                lblTime.Text = Session["BookingTime"]?.ToString();
                lblPaymentDate.Text = DateTime.Now.ToString();
            }
        }
    }
}