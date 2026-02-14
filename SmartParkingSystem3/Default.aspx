<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Default.aspx.cs"
    Inherits="SmartParkingSystem3._Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<!-- HERO SECTION -->
<div class="hero-section text-center text-white d-flex align-items-center justify-content-center">

    <div>
        <h1 class="display-3 fw-bold">
            Smart Parking System
        </h1>

        <p class="lead mt-3">
            Reserve your parking slot instantly and avoid the hassle.
        </p>

        <a href="ViewSlots.aspx" class="btn btn-warning btn-lg mt-4 me-3">
            🚗 Book Now
        </a>

        <a href="Register.aspx" class="btn btn-outline-light btn-lg mt-4">
            Create Account
        </a>
    </div>

</div>

<br /><br />

<!-- FEATURES -->
<div class="row text-center mt-5">

    <div class="col-md-4">
        <div class="card shadow p-4">
            <h4>⚡ Fast Booking</h4>
            <p>Instant slot reservation in seconds.</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow p-4">
            <h4>🔒 Secure Access</h4>
            <p>Login-based system for safe booking.</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="card shadow p-4">
            <h4>📍 Real-Time Status</h4>
            <p>Live availability updates every few seconds.</p>
        </div>
    </div>

</div>

</asp:Content>