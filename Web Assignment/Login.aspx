<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs" Inherits="Web_Assignment.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login - PyLearn</title>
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
            <h2>Welcome back</h2>

            <asp:Label Text="Email" runat="server" /><br />
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box"
                placeholder="Enter your email" /><br />
            <asp:RequiredFieldValidator ControlToValidate="txtEmail"
                ErrorMessage="Email is required." ForeColor="Red"
                runat="server" /><br />

            <asp:Label Text="Password" runat="server" /><br />
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-box"
                TextMode="Password" placeholder="Enter password" /><br />
            <asp:RequiredFieldValidator ControlToValidate="txtPassword"
                ErrorMessage="Password is required." ForeColor="Red"
                runat="server" /><br />

            <asp:Button ID="btnLogin" runat="server" Text="Login"
                CssClass="btn" OnClick="btnLogin_Click" /><br /><br />

            <asp:LinkButton ID="lnkForgot" runat="server" CausesValidation="false"
                OnClick="lnkForgot_Click">Forgot password?</asp:LinkButton><br /><br />

            <asp:Label ID="lblMessage" runat="server" /><br />

            <p>New to PyLearn? <a href="Register.aspx">Create an account</a></p>
        </div>

        <footer>
            <p>PyLearn © 2026</p>
        </footer>

    </form>
</body>
</html>
