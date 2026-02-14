using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null || Session["user"].ToString() != "admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        void LoadStats()
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                lblTotalSlots.Text = GetCount(con, "SELECT COUNT(*) FROM ParkingSlots");
                lblAvailable.Text = GetCount(con, "SELECT COUNT(*) FROM ParkingSlots WHERE IsAvailable = 1");
                lblBooked.Text = GetCount(con, "SELECT COUNT(*) FROM ParkingSlots WHERE IsAvailable = 0");
                lblUsers.Text = GetCount(con, "SELECT COUNT(*) FROM Users");
            }
        }

        string GetCount(SqlConnection con, string query)
        {
            SqlCommand cmd = new SqlCommand(query, con);
            return cmd.ExecuteScalar().ToString();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "UPDATE ParkingSlots SET IsAvailable = 1", con);

                cmd.ExecuteNonQuery();
            }

            LoadStats();
        }
    }
}