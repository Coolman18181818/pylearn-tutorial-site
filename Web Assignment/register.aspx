<%@ Page Language="C#" AutoEventWireup="true" 
    CodeBehind="Register.aspx.cs" Inherits="Web_Assignment.Register" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Register - PyLearn</title>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet" />
    <link href="StyleSheet.css" rel="stylesheet" />
    <link href="auth.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">

        <div class="navbar">
            <a href="Default.aspx">Home</a>
            <a href="Register.aspx">Register</a>
            <a href="Login.aspx">Login</a>
        </div>

        <div class="container">
            <h2>Create an Account</h2>

            <asp:Label Text="Full Name" runat="server" /><br />
            <asp:TextBox ID="txtName" runat="server" CssClass="input-box" 
                placeholder="Enter your full name" /><br />
            <asp:RequiredFieldValidator ControlToValidate="txtName"      
                ErrorMessage="Name is required." ForeColor="Red" 
                runat="server" /><br />

            <asp:Label Text="Email" runat="server" /><br />
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" 
                placeholder="Enter your email" /><br />
            <asp:RequiredFieldValidator ControlToValidate="txtEmail"
                ErrorMessage="Email is required." ForeColor="Red" 
                runat="server" />
            <asp:RegularExpressionValidator ControlToValidate="txtEmail"       
                ValidationExpression="\S+@\S+\.\S+" ForeColor="Red"
                ErrorMessage="Invalid email format." runat="server" /><br />

            <asp:Label Text="Password" runat="server" /><br />             
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-box"
                TextMode="Password" placeholder="Enter password" /><br />
            <asp:RequiredFieldValidator ControlToValidate="txtPassword"       
                ErrorMessage="Password is required." ForeColor="Red" 
                runat="server" /><br />

            <asp:Label Text="Confirm Password" runat="server" /><br />
            <asp:TextBox ID="txtConfirm" runat="server" CssClass="input-box"
                TextMode="Password" placeholder="Re-enter password" /><br />
            <asp:CompareValidator ControlToValidate="txtConfirm"
                ControlToCompare="txtPassword" ForeColor="Red"
                ErrorMessage="Passwords do not match." runat="server" /><br />

            <asp:Button ID="btnRegister" runat="server" Text="Register"
                CssClass="btn" OnClick="btnRegister_Click" /><br /><br />

            <asp:Label ID="lblMessage" runat="server" /><br />

            <p>Already have an account? <a href="Login.aspx">Login here</a></p>
        </div>

        <footer>
            <p>PyLearn © 2026</p>
        </footer>

    </form>
</body>
</html>