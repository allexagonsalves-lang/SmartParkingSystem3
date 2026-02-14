using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO ContactMessages (Name, Email, Message) VALUES (@n,@e,@m)", con);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@m", txtMessage.Text);

                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Message sent successfully!";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            txtName.Text = "";
            txtEmail.Text = "";
            txtMessage.Text = "";
        }
    }
}