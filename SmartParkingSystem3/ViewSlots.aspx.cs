using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace SmartParkingSystem3
{
    public partial class ViewSlots : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Protect page - must be logged in
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadSlots();
            }
        }

        void LoadSlots()
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT * FROM ParkingSlots", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // 🔄 Auto Refresh every 5 seconds
        protected void Timer1_Tick(object sender, EventArgs e)
        {
            lblMessage.Text = "Last Refreshed: " + DateTime.Now.ToString();
            lblMessage.ForeColor = System.Drawing.Color.Blue;

            LoadSlots();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "BookSlot")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int slotId = Convert.ToInt32(GridView1.Rows[index].Cells[0].Text);

                // 🔹 Get date & time controls from GridView row
                TextBox txtDate = (TextBox)GridView1.Rows[index].FindControl("txtDate");
                DropDownList ddlTime = (DropDownList)GridView1.Rows[index].FindControl("ddlTime");

                if (string.IsNullOrEmpty(txtDate.Text))
                {
                    lblMessage.Text = "Please select booking date.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    // 🔹 Check if slot is still available
                    SqlCommand checkCmd = new SqlCommand(
                        "SELECT IsAvailable FROM ParkingSlots WHERE SlotId=@id", con);

                    checkCmd.Parameters.AddWithValue("@id", slotId);

                    bool isAvailable = Convert.ToBoolean(checkCmd.ExecuteScalar());

                    if (isAvailable)
                    {
                        // 🟡 Instead of updating DB → store booking info in Session
                        Session["SlotId"] = slotId;
                        Session["BookingDate"] = txtDate.Text;
                        Session["BookingTime"] = ddlTime.SelectedValue;

                        Response.Redirect("Payment.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Slot already booked!";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }
    }
}