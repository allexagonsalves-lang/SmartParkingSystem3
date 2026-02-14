<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Contact.aspx.cs"
    Inherits="SmartParkingSystem3.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="row justify-content-center">
    <div class="col-md-6">

        <h2 class="mb-4 text-center">Contact Us</h2>

        <!-- 📧 Company Email Display -->
        <div class="alert alert-info text-center">
            <strong>Email:</strong> support@smartparking.com <br />
            <strong>Phone:</strong> +91 98765 43210
        </div>

        <p class="text-center text-muted">
            Or send us a message using the form below:
        </p>

        <div class="mb-3">
            <asp:TextBox ID="txtName" runat="server"
                CssClass="form-control"
                Placeholder="Your Name"></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtEmail" runat="server"
                CssClass="form-control"
                Placeholder="Your Email"></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtMessage" runat="server"
                TextMode="MultiLine"
                Rows="4"
                CssClass="form-control"
                Placeholder="Your Message"></asp:TextBox>
        </div>

        <asp:Button ID="btnSend" runat="server"
            Text="Send Message"
            CssClass="btn btn-primary w-100"
            OnClick="btnSend_Click" />

        <br /><br />

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

    </div>
</div>

</asp:Content>