<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Receipt.aspx.cs"
    Inherits="SmartParkingSystem3.Receipt"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow p-4">

                <h2 class="text-center text-success mb-4">Payment Successful 🎉</h2>

                <hr />

                <p><strong>Slot ID:</strong>
                    <asp:Label ID="lblSlot" runat="server"></asp:Label>
                </p>

                <p><strong>Booking Date:</strong>
                    <asp:Label ID="lblDate" runat="server"></asp:Label>
                </p>

                <p><strong>Booking Time:</strong>
                    <asp:Label ID="lblTime" runat="server"></asp:Label>
                </p>

                <p><strong>Amount Paid:</strong> ₹100</p>

                <p><strong>Payment Date:</strong>
                    <asp:Label ID="lblPaymentDate" runat="server"></asp:Label>
                </p>

                <hr />

                <asp:Button ID="btnBack"
                    runat="server"
                    Text="Back to Home"
                    CssClass="btn btn-primary w-100"
                    PostBackUrl="Default.aspx" />

            </div>

        </div>
    </div>

</asp:Content>