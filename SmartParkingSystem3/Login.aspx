<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="SmartParkingSystem3.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-4">

            <h2 class="mb-4 text-center">User Login</h2>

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

            <asp:Button ID="btnLogin" runat="server"
                Text="Login"
                CssClass="btn btn-primary w-100"
                OnClick="btnLogin_Click" />

            <br /><br />

            <asp:Label ID="lblLoginMsg" runat="server"></asp:Label>

        </div>
    </div>

</asp:Content>