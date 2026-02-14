using System;
using System.Data.SqlClient;
using System.Configuration;

namespace SmartParkingSystem3
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["user"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void PaymentMethodChanged(object sender, EventArgs e)
        {
            pnlUPI.Visible = rblPaymentMethod.SelectedValue == "UPI";
            pnlCard.Visible = rblPaymentMethod.SelectedValue == "Card";
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            string method = rblPaymentMethod.SelectedValue;

            if (string.IsNullOrEmpty(method))
            {
                lblPaymentMsg.Text = "Please select payment method.";
                lblPaymentMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (method == "UPI")
            {
                if (string.IsNullOrWhiteSpace(txtUPI.Text))
                {
                    lblPaymentMsg.Text = "Please enter UPI ID.";
                    lblPaymentMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            if (method == "Card")
            {
                if (txtCardNumber.Text.Length < 12)
                {
                    lblPaymentMsg.Text = "Invalid Card Number.";
                    lblPaymentMsg.ForeColor = System.Drawing.Color.Red;
                    return;
                }
            }

            // If validation passed → redirect to receipt
            Response.Redirect("Receipt.aspx");
        }
    }
}