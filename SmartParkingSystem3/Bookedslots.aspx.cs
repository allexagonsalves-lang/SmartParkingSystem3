using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace SmartParkingSystem3
{
    public partial class BookedSlots : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadBookedSlots();
            }
        }

        void LoadBookedSlots()
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT SlotId, SlotNumber FROM ParkingSlots WHERE IsAvailable = 0", con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelSlot")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                int slotId = Convert.ToInt32(GridView1.Rows[index].Cells[0].Text);

                string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand(
                        "UPDATE ParkingSlots SET IsAvailable = 1 WHERE SlotId=@id", con);

                    cmd.Parameters.AddWithValue("@id", slotId);
                    cmd.ExecuteNonQuery();
                }

                LoadBookedSlots();
            }
        }
    }
}