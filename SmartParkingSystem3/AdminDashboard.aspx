<%@ Page Title="Admin Dashboard" Language="C#" 
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="AdminDashboard.aspx.cs"
    Inherits="SmartParkingSystem3.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<h2 class="mb-4 text-center">Admin Dashboard</h2>

<div class="row text-center">

    <div class="col-md-3">
        <div class="card bg-primary text-white p-4">
            <h3><asp:Label ID="lblTotalSlots" runat="server" /></h3>
            <p>Total Slots</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-success text-white p-4">
            <h3><asp:Label ID="lblAvailable" runat="server" /></h3>
            <p>Available Slots</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-danger text-white p-4">
            <h3><asp:Label ID="lblBooked" runat="server" /></h3>
            <p>Booked Slots</p>
        </div>
    </div>

    <div class="col-md-3">
        <div class="card bg-dark text-white p-4">
            <h3><asp:Label ID="lblUsers" runat="server" /></h3>
            <p>Total Users</p>
        </div>
    </div>

</div>

<br />

<div class="text-center">
    <asp:Button ID="btnReset" runat="server"
        Text="Reset All Slots"
        CssClass="btn btn-warning"
        OnClick="btnReset_Click" />
</div>

</asp:Content>