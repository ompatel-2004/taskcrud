<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="user.aspx.cs" Inherits="taskcrud.user" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User CRUD with GridView</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #f4f4f9; margin:0; padding:20px;">

    <form id="form1" runat="server">
        <div style="max-width: 800px; margin: auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1);">

            <h2 style="text-align:center; color:#333; margin-bottom:20px;">User Management (CRUD)</h2>

            <!-- Input fields -->
            <div style="margin-bottom:15px;">
                <label for="txtName" style="display:inline-block; width:100px; font-weight:bold;">Name:</label>
                <asp:TextBox ID="txtName" runat="server" 
                    style="width:250px; padding:6px; border:1px solid #ccc; border-radius:4px;" />
            </div>

            <div style="margin-bottom:15px;">
                <label for="txtEmail" style="display:inline-block; width:100px; font-weight:bold;">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" 
                    style="width:250px; padding:6px; border:1px solid #ccc; border-radius:4px;" />
            </div>

            <div style="margin-bottom:20px;">
                <label for="txtAge" style="display:inline-block; width:100px; font-weight:bold;">Age:</label>
                <asp:TextBox ID="txtAge" runat="server" 
                    style="width:250px; padding:6px; border:1px solid #ccc; border-radius:4px;" />
            </div>

            <asp:Button ID="btnAdd" runat="server" Text="Add User" 
                OnClick="btnAdd_Click" 
                style="background-color:#4CAF50; color:white; padding:8px 16px; border:none; border-radius:4px; cursor:pointer;" />
            
            <hr style="margin:25px 0;" />

            <!-- GridView -->
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                DataKeyNames="UserID" OnRowEditing="GridView1_RowEditing"
                OnRowUpdating="GridView1_RowUpdating" OnRowCancelingEdit="GridView1_RowCancelingEdit"
                OnRowDeleting="GridView1_RowDeleting"
                style="width:100%; border-collapse:collapse; margin-top:20px;">

                <HeaderStyle BackColor="#4CAF50" ForeColor="white" Font-Bold="true" />
                <RowStyle BackColor="#f9f9f9" />
                <AlternatingRowStyle BackColor="#ffffff" />
                <SelectedRowStyle BackColor="#d1e7dd" />

                <Columns>
                    <asp:BoundField DataField="UserID" HeaderText="ID" ReadOnly="true" />
                    <asp:BoundField DataField="UserName" HeaderText="Name" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Age" HeaderText="Age" />
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" />
                </Columns>
            </asp:GridView>

        </div>
    </form>

</body>
</html>
