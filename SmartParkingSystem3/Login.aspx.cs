using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM Users WHERE Username=@u AND Password=@p", con);

                cmd.Parameters.AddWithValue("@u", txtUsername.Text);
                cmd.Parameters.AddWithValue("@p", txtPassword.Text);

                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    Session["user"] = txtUsername.Text;
                    Response.Redirect("ViewSlots.aspx");
                }
                else
                {
                    lblLoginMsg.Text = "Invalid username or password!";
                    lblLoginMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}