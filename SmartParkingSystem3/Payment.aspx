<%@ Page Title="Payment" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Payment.aspx.cs"
    Inherits="SmartParkingSystem3.Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2 class="mb-4">Complete Payment</h2>

<div class="card p-4 shadow">

    <p><strong>Slot ID:</strong> <%= Session["SlotId"] %></p>
    <p><strong>Date:</strong> <%= Session["BookingDate"] %></p>
    <p><strong>Time:</strong> <%= Session["BookingTime"] %></p>
    <p><strong>Amount:</strong> ₹100</p>

    <hr />

    <h5>Select Payment Method</h5>

    <asp:RadioButtonList ID="rblPaymentMethod" runat="server"   AutoPostBack="true"
    OnSelectedIndexChanged="PaymentMethodChanged" CssClass="mb-3">
        <asp:ListItem Text="UPI" Value="UPI" />
        <asp:ListItem Text="Credit Card" Value="Card" />
    </asp:RadioButtonList>

    <!-- Fake UPI -->
    <asp:Panel ID="pnlUPI" runat="server" Visible="false">
        <asp:TextBox ID="txtUPI" runat="server"
            CssClass="form-control mb-3"
            Placeholder="Enter UPI ID (example@upi)" />
    </asp:Panel>

    <!-- Credit Card UI -->
    <asp:Panel ID="pnlCard" runat="server" Visible="false">
        <asp:TextBox ID="txtCardNumber" runat="server"
            CssClass="form-control mb-2"
            Placeholder="Card Number" />
        <asp:TextBox ID="txtExpiry" runat="server"
            CssClass="form-control mb-2"
            Placeholder="MM/YY" />
        <asp:TextBox ID="txtCVV" runat="server"
            CssClass="form-control mb-3"
            Placeholder="CVV" />
    </asp:Panel>

    <asp:Button ID="btnPay" runat="server"
        Text="Pay Now"
        CssClass="btn btn-success w-100"
        OnClick="btnPay_Click" />

    <br /><br />

    <asp:Label ID="lblPaymentMsg" runat="server" Font-Bold="true"></asp:Label>

</div>

</asp:Content>