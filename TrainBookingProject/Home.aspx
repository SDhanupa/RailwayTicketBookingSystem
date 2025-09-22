<%@ Page Title="" Language="C#" MasterPageFile="~/BusBookingMaster.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="BusBookingProject.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Linking the external CSS file -->
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
    <script src="https://code.jquery.com/jquery-1.12.4.js"></script>
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.js"></script>
    <script>
        $(function () {
            $("#txtJourneyDate").datepicker();
        });
        $(function () {
            $("#txtReturnJourneyDate").datepicker();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

            <style>

            body {
    background-color: #1affff; /* Background color for the whole page */
}


            .panel-default {
    background-color: rgba(255, 255, 255, 0.8); /* Background color with transparency */
    border-color: #ddd; /* Border color */
    border-radius: 5px; /* Border radius */
    box-shadow: 0 1px 1px rgba(0,0,0,0.05); /* Box shadow */
}

.panel-default .panel-heading {
    background-color: #f5f5f5; /* Panel heading background color */
    border-bottom: 1px solid #ddd; /* Border color */
    border-radius: 5px 5px 0 0; /* Border radius */
}

.panel-default .panel-title {
    font-size: 18px; /* Panel title font size */
    font-weight: bold; /* Panel title font weight */
    padding: 10px 15px; /* Panel title padding */
}

.panel-default .panel-body {
    padding: 15px; /* Panel body padding */
}

.form-group {
    margin-bottom: 15px; /* Margin bottom for form groups */
}

.input-sm {
    height: 30px; /* Height for small input fields */
}

.floatlabel {
    position: relative; /* Relative positioning for floating labels */
}

.floatlabel label {
    position: absolute; /* Absolute positioning for floating labels */
    top: 0; /* Top position */
    left: 0; /* Left position */
    padding: 7px 10px; /* Padding */
    font-size: 12px; /* Font size */
    color: #888; /* Label color */
    pointer-events: none; /* Pointer events */
    transition: all 0.3s; /* Transition */
}

.floatlabel input:focus + label,
.floatlabel input:not(:placeholder-shown) + label {
    top: -20px; /* Move label up when input is focused or not empty */
    font-size: 10px; /* Smaller font size for focused or non-empty inputs */
    color: #337ab7; /* Label color when input is focused or not empty */
}

.btn-block {
    display: block; /* Display as block element */
    width: 100%; /* Full width button */
    margin-top: 10px; /* Margin top */
}





 </style>
    <div class="container" style="margin-top:8%">
        <div class="row ">
            <div class="col-lg-4 col-sm-4 col-md-2 col-sm-offset-2 col-md-offset-2" style="margin-left:30%">
                <div class="panel panel-default">
                    <div class="panel-heading">
                        <h3 class="panel-title">Search For Available Buses</h3>
                    </div>
                    <div class="panel-body">
                        <div id="divMessage" runat="server" />
                        <div class="col-xs-12 col-sm-12 col-md-12">
                            <div class="form-group">
                                <asp:Label ID="lblAccType" runat="server" Text="From" Font-Bold="true"></asp:Label>
                                <asp:DropDownList ID="ddlOrigin" class="form-control input-sm floatlabel" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-12">
                            <div class="form-group">
                                <asp:Label ID="Label1" runat="server" Text="To" Font-Bold="true"></asp:Label>
                                <asp:DropDownList ID="ddlDestination" class="form-control input-sm floatlabel" runat="server">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-12">
                            <div class="form-group">
                                <asp:Label ID="lblDate" runat="server" Text="Travel Date" Font-Bold="true"></asp:Label>
                                <asp:TextBox ID="txtDate" runat="server" placeholder="DD/MM/YYYY Format" class="form-control input-sm floatlabel"></asp:TextBox>
                            </div>
                        </div>
                        <div class="col-xs-12 col-sm-12 col-md-12">
                            <div class="form-group">
                                <asp:Button ID="btnSearch" runat="server" Text="Search Buses" class="btn btn-info btn-block" OnClick="btnSearch_Click"/>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
