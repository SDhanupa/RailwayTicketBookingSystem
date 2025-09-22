<%@ Page Title="" Language="C#" MasterPageFile="~/BusBookingMaster.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="BusBookingProject.AboutUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <style>

            body {
    background-color: #1ac6ff; /* Background color for the whole page */
}


            p {
    font-size: large;
    line-height: 1.6; /* Adjust line height for better readability */
    color: #333; /* Text color */
    margin: 20px 0; /* Add margin for better spacing */
}


 </style>


    <div class="container" style="margin-top:6%">
        <div class="panel panel-default">
            <div class="panel-heading">
                <div class="panel-title">
                    <h3>About Us</h3>
                </div>
            </div>
            <div class="panel-body">
                <p style="font-size:large">
We at the Sri Lankan Transport Board (SLTB) pride ourselves on being a premier service provider for public transportation across Sri Lanka. With an extensive network covering urban, suburban, and rural areas, we ensure accessibility for all citizens. Our commitment to efficiency guarantees swift and reliable services compared to other providers. At SLTB, we prioritize customer satisfaction, offering a supportive service environment for our passengers. With our dedicated 24/7 support facility, we ensure that every query is promptly addressed, providing peace of mind to our valued customers
                </p>
            </div>
        </div>
    </div>
</asp:Content>
