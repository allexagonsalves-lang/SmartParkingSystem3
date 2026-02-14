using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class Feedback : System.Web.UI.Page
    {
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Feedback (Name, Message) VALUES (@n, @m)", con);

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@m", txtMessage.Text);

                cmd.ExecuteNonQuery();
            }

            lblFeedbackMsg.Text = "Thank you for your feedback!";
            lblFeedbackMsg.ForeColor = System.Drawing.Color.Green;

            txtName.Text = "";
            txtMessage.Text = "";
        }
    }
}