<%@ Page Title="View Slots" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="ViewSlots.aspx.cs"
    Inherits="SmartParkingSystem3.ViewSlots" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">Available Parking Slots</h2>

    <!-- Required for UpdatePanel -->
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>

            <!-- Auto Refresh Timer (5000ms = 5 seconds) -->
            <asp:Timer ID="Timer1" runat="server"
                Interval="30000"
                OnTick="Timer1_Tick" />

            <asp:GridView ID="GridView1" runat="server"
                CssClass="table table-bordered table-striped"
                AutoGenerateColumns="False"
                OnRowCommand="GridView1_RowCommand">

                <Columns>
                    <asp:BoundField DataField="SlotId" HeaderText="Slot ID" />
                    <asp:BoundField DataField="SlotNumber" HeaderText="Slot Number" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStatus" runat="server"
                                Text='<%# Convert.ToBoolean(Eval("IsAvailable")) ? "Available" : "Booked" %>'
                                ForeColor='<%# Convert.ToBoolean(Eval("IsAvailable")) ? System.Drawing.Color.Green : System.Drawing.Color.Red %>'>
                            </asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>

                   <asp:TemplateField HeaderText="Booking">
    <ItemTemplate>

        <asp:TextBox ID="txtDate"
            runat="server"
            TextMode="Date"
            CssClass="form-control mb-2"
            Visible='<%# Convert.ToBoolean(Eval("IsAvailable")) %>' />

        <asp:DropDownList ID="ddlTime"
            runat="server"
            CssClass="form-control mb-2"
            Visible='<%# Convert.ToBoolean(Eval("IsAvailable")) %>'>

            <asp:ListItem Text="09:00 AM - 11:00 AM" />
            <asp:ListItem Text="11:00 AM - 01:00 PM" />
            <asp:ListItem Text="02:00 PM - 04:00 PM" />
            <asp:ListItem Text="04:00 PM - 06:00 PM" />

        </asp:DropDownList>

        <asp:Button ID="btnBook"
            runat="server"
            Text="Book"
            CssClass="btn btn-sm btn-primary"
            CommandName="BookSlot"
            CommandArgument='<%# Container.DataItemIndex %>'
            Visible='<%# Convert.ToBoolean(Eval("IsAvailable")) %>' />

    </ItemTemplate>
</asp:TemplateField>
                </Columns>

            </asp:GridView>

            <br />

            <asp:Label ID="lblMessage" runat="server" Font-Bold="true"></asp:Label>

        </ContentTemplate>
    </asp:UpdatePanel>

</asp:Content>