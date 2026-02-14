using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM Users WHERE Username=@u", con);

                checkCmd.Parameters.AddWithValue("@u", txtUsername.Text);

                int exists = (int)checkCmd.ExecuteScalar();

                if (exists > 0)
                {
                    lblMsg.Text = "Username already exists!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Users VALUES (@u,@p)", con);

                cmd.Parameters.AddWithValue("@u", txtUsername.Text);
                cmd.Parameters.AddWithValue("@p", txtPassword.Text);

                cmd.ExecuteNonQuery();

                lblMsg.Text = "Registration successful!";
                lblMsg.ForeColor = System.Drawing.Color.Green;
            }
        }
    }
}