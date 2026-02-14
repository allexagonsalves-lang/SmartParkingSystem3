<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Register.aspx.cs"
    Inherits="SmartParkingSystem3.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="row justify-content-center">
    <div class="col-md-4">

        <h2 class="mb-4 text-center">Create Account</h2>

        <div class="mb-3">
            <asp:TextBox ID="txtUsername" runat="server"
                CssClass="form-control"
                Placeholder="Username"></asp:TextBox>
        </div>

        <div class="mb-3">
            <asp:TextBox ID="txtPassword" runat="server"
                TextMode="Password"
                CssClass="form-control"
                Placeholder="Password"></asp:TextBox>
        </div>

        <asp:Button ID="btnRegister" runat="server"
            Text="Register"
            CssClass="btn btn-success w-100"
            OnClick="btnRegister_Click" />

        <br /><br />

        <asp:Label ID="lblMsg" runat="server"></asp:Label>

    </div>
</div>

</asp:Content>