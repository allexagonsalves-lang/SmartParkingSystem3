<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="PaymentHistory.aspx.cs"
    Inherits="SmartParkingSystem3.PaymentHistory"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">

        <h2 class="mb-4 text-center">💳 Payment History</h2>

        <asp:GridView ID="GridView1" runat="server"
            CssClass="table table-bordered table-striped table-hover"
            AutoGenerateColumns="False">

            <Columns>
                <asp:BoundField DataField="SlotId" HeaderText="Slot ID" />
                <asp:BoundField DataField="BookingDate" HeaderText="Booking Date" />
                <asp:BoundField DataField="BookingTime" HeaderText="Booking Time" />
                <asp:BoundField DataField="Amount" HeaderText="Amount (₹)" />
                <asp:BoundField DataField="PaymentDate" HeaderText="Payment Date" />
                <asp:BoundField DataField="PaymentMethod" HeaderText="Method" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
            </Columns>

        </asp:GridView>

        <asp:Label ID="lblMsg" runat="server" CssClass="text-danger"></asp:Label>

    </div>

</asp:Content>