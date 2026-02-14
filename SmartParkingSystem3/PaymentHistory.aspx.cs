using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class PaymentHistory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadPayments();
            }
        }

        void LoadPayments()
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlDataAdapter da = new SqlDataAdapter(
                    "SELECT SlotId, BookingDate, BookingTime, Amount, PaymentDate, PaymentMethod, Status FROM Payments WHERE Username=@user",
                    con);

                da.SelectCommand.Parameters.AddWithValue("@user", Session["user"].ToString());

                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
                else
                {
                    lblMsg.Text = "No payment history found.";
                }
            }
        }
    }
}