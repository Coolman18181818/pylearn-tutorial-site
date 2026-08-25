<%@ Page Language="C#" AutoEventWireup="true" 
    CodeBehind="Default.aspx.cs" Inherits="Web_Assignment.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Home</title>
    <link href="style.css" rel="stylesheet" />
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <a href="Default.aspx">Home</a>
        <a href="about.html">About</a>
    </div>

    <!-- Main Content -->
    <form runat="server">
    <div class="container">
        <h1>Welcome to My Learning Website</h1>
        <p>Enter your name below to get started.</p>

        <br />

        <label>Your Name:</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" placeholder="Enter your name"/>

        <label>Your Email:</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" placeholder="Enter your email"/>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit" 
            CssClass="btn" OnClick="btnSubmit_Click"/>

        <asp:Label ID="lblMessage" runat="server" CssClass="message"/>
    </div>
    </form>

    <!-- Footer -->
    <footer>
        <p>Learning Website © 2026</p>
    </footer>

</body>
</html>