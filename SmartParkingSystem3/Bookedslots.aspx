<%@ Page Title="Booked Slots" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="BookedSlots.aspx.cs"
    Inherits="SmartParkingSystem3.BookedSlots" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">Booked Parking Slots</h2>

  <asp:GridView ID="GridView1" runat="server"
    CssClass="table table-bordered table-striped"
    AutoGenerateColumns="False"
    OnRowCommand="GridView1_RowCommand">

    <Columns>
        <asp:BoundField DataField="SlotId" HeaderText="Slot ID" />
        <asp:BoundField DataField="SlotNumber" HeaderText="Slot Number" />

        <asp:ButtonField Text="Cancel"
            ButtonType="Button"
            CommandName="CancelSlot"
            HeaderText="Action" />
    </Columns>

</asp:GridView>

</asp:Content>