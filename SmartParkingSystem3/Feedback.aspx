<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Feedback.aspx.cs"
    Inherits="SmartParkingSystem3.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="row justify-content-center">
        <div class="col-md-6">

            <h2 class="mb-4 text-center">Give Feedback</h2>

            <div class="mb-3">
                <asp:TextBox ID="txtName" runat="server"
                    CssClass="form-control"
                    Placeholder="Your Name"></asp:TextBox>
            </div>

            <div class="mb-3">
                <asp:TextBox ID="txtMessage" runat="server"
                    TextMode="MultiLine"
                    Rows="4"
                    CssClass="form-control"
                    Placeholder="Your Feedback"></asp:TextBox>
            </div>

            <asp:Button ID="btnSubmit" runat="server"
                Text="Submit Feedback"
                CssClass="btn btn-success w-100"
                OnClick="btnSubmit_Click" />

            <br /><br />

            <asp:Label ID="lblFeedbackMsg" runat="server"></asp:Label>

        </div>
    </div>

</asp:Content>