<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="test.aspx.cs" Inherits="Web_Assignment.tey_and_test" %>     <!-- Handshake -->

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> Test</title>
    <style><a href="Default.aspx.cs">Default.aspx.cs</a>
        .hello{
            background-color: #00ff90;
            padding: 100px;
            display: flex;
        }

        .hello a{ 
            color: white;
            text-decoration:none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <nav class="hello">
            Hello Navbar
            Im sam 
            <a href="Default.aspx">Home</a>
            <a href="register.aspx">register.aspx</a>
            <a href="Tutorials.aspx">Tutorial</a>

      
        </nav>
        <div>
            <asp:Label ID="lblGreeting" runat="server" /><br />
            <asp:Button ID="btnSayHi" runat="server" Text="Appearing" OnClick="this_is_my_btn_name" />
        </div>


        <!-- new div block --> 
        <div style="margin-top: 30px;">
            <p id="jsText"> This text willchange with NO reload.</p>
            <button type="button" onclick="changeText()">Click me (JavaScript)</button>

        </div>


    </form>

    <script>
        function changeText() {
            var now = new Date();
            document.getElementById("jsText").innerText = "Hi Sam! Clicked at " + now.toLocaleTimeString();
        }
    </script>
</body>
</html>
