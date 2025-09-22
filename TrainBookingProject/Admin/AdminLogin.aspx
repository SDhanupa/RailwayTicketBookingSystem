<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="BusBookingProject.Admin.AdminLogin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style type="text/css">
        body {
            /* Safari 4-5, Chrome 1-9 */
           -- background: -webkit-gradient(radial, center center, 0, center center, 460, from(#1a82f7), to(#2F2727));
            /* Safari 5.1+, Chrome 10+ */
           -- background: -webkit-radial-gradient(circle, #1a82f7, #2F2727);
            /* Firefox 3.6+ */
            background: -moz-radial-gradient(circle, #1a82f7, #2F2727);
            /* IE 10 */
            background: -ms-radial-gradient(circle, #1a82f7, #2F2727);
            height: 600px;
        }

        .centered-form {
            margin-top: 10%;
        }

            .centered-form .panel {
                background: rgba(255, 255, 255, 0.8);
                box-shadow: rgba(0, 0, 0, 0.3) 20px 20px 20px;
            }

        label.label-floatlabel {
            font-weight: bold;
            color: #46b8da;
            font-size: 11px;
        }

                    body {
    background-color: #1affff; /* Background color for the whole page */
}

.panel-default {
    background-color: rgba(255, 255, 255, 0.8); /* Background color with transparency */
    border-color: #ddd; /* Border color */
    border-radius: 5px; /* Border radius */
    box-shadow: 0 1px 1px rgba(0,0,0,0.05); /* Box shadow */
}

.panel-heading-custom {
    background-color: #337ab7; /* Panel heading background color */
    border-radius: 5px 5px 0 0; /* Border radius */
}

.panel-heading-custom .panel-title {
    font-size: 18px; /* Panel title font size */
    font-weight: bold; /* Panel title font weight */
    padding: 10px 15px; /* Panel title padding */
    color: black; /* Panel title color */
}

.panel-body {
    padding: 15px; /* Panel body padding */
}

.form-horizontal .form-group {
    margin-bottom: 15px; /* Margin bottom for form groups */
}

.input-group-addon {
    background-color: #f5f5f5; /* Input group addon background color */
    border: 1px solid #ccc; /* Input group addon border */
}

.form-control {
    height: 34px; /* Form control height */
}

.btn-success {
    background-color: #5cb85c; /* Button background color */
    border-color: #4cae4c; /* Button border color */
    color: #fff; /* Button text color */
}

.btn-success:hover,
.btn-success:focus {
    background-color: #4cae4c; /* Button background color on hover/focus */
    border-color: #398439; /* Button border color on hover/focus */
}

.checkbox label {
    font-weight: normal; /* Checkbox label font weight */
    color: #333; /* Checkbox label color */
}

.modal-content {
    background-color: rgba(255, 255, 255, 0.8); /* Modal content background color with transparency */
}

.modal-title {
    color: #333; /* Modal title color */
}


    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="padding100" style="margin-top:3%">
        <div class="container">
            <div id="loginbox" style="margin-top: 10%;"  class="mainbox col-md-6 col-md-offset-3 col-sm-8 col-sm-offset-2">
                <div class="panel panel-default">
                    <div class="panel-heading panel-heading-custom">
                        <div class="panel-title">
                            Admin Login
                        </div>
                    </div>
                    <div style="padding-top: 30px" class="panel-body">
                        <asp:Label ID="lblErrorMsg" runat="server" /><br />
                        <br />
                        <asp:ValidationSummary ID="vsLogin" runat="server" CssClass="alert alert-danger" ShowSummary="true" ValidationGroup="vgLogin" />
                        <div id="loginform" class="form-horizontal" role="form">
                            <div style="margin-bottom: 25px" class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-user"></i></span>
                                <asp:TextBox runat="server" ID="txtUserId" placeholder="Enter Admin Id" CssClass="form-control" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUserId" Display="None" ID="rfvLoginId" ValidationGroup="vgLogin"
                                    CssClass="text-danger" ErrorMessage="The email field is required." /><br />
                            </div>
                            <div style="margin-bottom: 25px" class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-lock"></i></span>
                                <asp:TextBox runat="server" ID="txtPassword" TextMode="Password" placeholder="Enter password here" CssClass="form-control" />
                                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" Display="None" CssClass="text-danger" ID="rfvPassword"
                                    ErrorMessage="The password field is required." ValidationGroup="vgLogin" />
                            </div>
                            <div class="input-group">
                                <div class="checkbox">
                                    <label>
                                        <asp:CheckBox runat="server" ID="RememberMe" />
                                        <asp:Label runat="server" AssociatedControlID="RememberMe"></asp:Label>
                                    </label>
                                </div>
                            </div>
                            <div  class="form-group">
                                <!-- Button -->
                                <div class="col-sm-12 controls">
                                    <asp:Button runat="server" ID="btnLogin" Text="Log in" CssClass="btn btn-success" style="width:auto;"   ValidationGroup="vgLogin" CausesValidation="True" OnClick="btnLogin_Click" /><br /><br />
                                </div>
                            </div>
                        </div>
                    </div>
                    <div id="myModal" class="modal fade" role="dialog">
                        <div class="modal-dialog">
                            <!-- Modal content-->
                            <%--<div class="modal-content">
                                <div class="modal-header">
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    <h4 class="modal-title">Password Recovery</h4>
                                </div>
                                <div class="modal-body">
                                    <div class="form-group">
                                        <div class="col-lg-5"><label>Enter Registered Mobile</label></div>
                                        <div class="col-lg-7">
                                            <asp:TextBox ID="txtContactNo" runat="server" CssClass="form-control" />
                                            <asp:RequiredFieldValidator ID="rfvContactNo" runat="server" ControlToValidate="txtContactNo" ValidationGroup="vgPassReovery"
                                                SetFocusOnError="true" ErrorMessage="Please enter your registered mobile." ForeColor="Red" />
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <asp:Button ID="btnSend" runat="server" Text="Send Password"  CssClass="btn btn-success" ValidationGroup="vgPassReovery" />
                                    <button type="button" class="btn btn-default" data-dismiss="modal" >Close</button>
                                </div>
                            </div>--%>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
