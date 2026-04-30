<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RegestrationMain.aspx.cs" Inherits="ThreeTierArchforRegestration.RegestrationMain" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center">
                <tr>
                    <td>
                       <asp:Label ID="lblname" runat="server" Text="Name: "></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtname" runat="server" ></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rvfname" runat="server" ControlToValidate="txtname" ErrorMessage="Please enter name" ForeColor="Red"></asp:RequiredFieldValidator>

                    </td>
                </tr>
                <tr>
                     <td>
    <asp:Label ID="lblage" runat="server" Text="Age: "></asp:Label>
 </td>
 <td>
     <asp:TextBox ID="txtage" runat="server" ></asp:TextBox>
       <asp:RequiredFieldValidator ID="rfvage" runat="server" ControlToValidate="txtage" ErrorMessage="Please enter age" ForeColor="Red"></asp:RequiredFieldValidator>
     <asp:RangeValidator ID="rvage" runat="server" ControlToValidate="txtage" ErrorMessage="Age should in the Range of 18-35" ForeColor="Red" MinimumValue="18" MaximumValue="35"></asp:RangeValidator>
 </td>
                </tr>
                <tr>
                     <td>
    <asp:Label ID="lblemail" runat="server" Text="Email: "></asp:Label>
 </td>
 <td>
     <asp:TextBox ID="txtemail" runat="server" ></asp:TextBox>
       <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtemail" ErrorMessage="Please enter Email" ForeColor="Red"></asp:RequiredFieldValidator>
     <asp:RegularExpressionValidator ID="revemail" runat="server" ControlToValidate="txtemail" ErrorMessage="MailID should be in MailExpression (ex abc@gmail.com)" ForeColor="Red" ValidationExpression="^[A-Za-z0-9]+@[A-Za-z0-9]+\.[A-Za-z]{2,}$"></asp:RegularExpressionValidator>
 </td>
                </tr>
                <tr>
                     <td>
    <asp:Label ID="lblpw" runat="server" Text="Password: "></asp:Label>
 </td>
 <td>
     <asp:TextBox ID="txtpw" runat="server" ></asp:TextBox>
     <asp:RequiredFieldValidator ID="rfvpw" runat="server" ControlToValidate="txtpw" ErrorMessage="Please enter Password" ForeColor="Red"></asp:RequiredFieldValidator>
 </td>
                </tr>
                <tr>
                     <td>
    <asp:Label ID="lblcpw" runat="server" Text="ConfirmPassword: "></asp:Label>
 </td>
 <td>
     <asp:TextBox ID="txtcpw" runat="server" ></asp:TextBox>
     <asp:RequiredFieldValidator ID="rfvcpw" runat="server" ControlToValidate="txtcpw" ErrorMessage="Please enter ConfirmPassword" ForeColor="Red"></asp:RequiredFieldValidator>
     <asp:CompareValidator ID="cvcpw" runat="server" ControlToValidate="txtcpw" ControlToCompare="txtpw" ErrorMessage="Password and ConfirmPassword should be Same" ForeColor="Red"></asp:CompareValidator>
 </td>
                </tr>
                <tr>
                     <td>
    <asp:Label ID="lblphno" runat="server" Text="Mobile NO: "></asp:Label>
 </td>
 <td>
     <asp:TextBox ID="txtphno" runat="server" ></asp:TextBox>
     <asp:RequiredFieldValidator ID="rfvphno" runat="server" ControlToValidate="txtphno" ErrorMessage="Please enter Mobile No" ForeColor="Red"></asp:RequiredFieldValidator>
      <asp:RegularExpressionValidator ID="revphno" runat="server" ControlToValidate="txtphno" ErrorMessage="MobileNumber Contain 10 Digits" ForeColor="Red" ValidationExpression="^\d{10}$"></asp:RegularExpressionValidator>
 </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
                     </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <asp:GridView ID="gvdata" runat="server" AutoGenerateColumns="false" AllowPaging="true" PageSize="5"
                            DataKeyNames="rid"
                            CellPadding="4" ForeColor="#333333" GridLines="None" OnPageIndexChanging="gvdata_PageIndexChanging" OnRowCancelingEdit="gvdata_RowCancelingEdit" OnRowDeleting="gvdata_RowDeleting" OnRowEditing="gvdata_RowEditing" OnRowUpdating="gvdata_RowUpdating">
                            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                            <EditRowStyle BackColor="#999999" />
                            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                            <SortedAscendingCellStyle BackColor="#E9E7E2" />
                            <SortedAscendingHeaderStyle BackColor="#506C8C" />
                            <SortedDescendingCellStyle BackColor="#FFFDF8" />
                            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />

                            <Columns>
                                <asp:TemplateField HeaderText="Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblgvname" runat="server" Text='<%#Bind("rname") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                        <asp:TextBox ID="txtgvname" runat="server" Text='<%#Bind("rname") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Age">
                                    <ItemTemplate>
                                       <asp:Label ID="lblgvage" runat="server" Text='<%#Bind("age") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                         <asp:TextBox ID="txtgvage" runat="server" Text='<%#Bind("age") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Email">
                                    <ItemTemplate>
                                        <asp:Label ID="lblgvemail" runat="server" Text='<%#Bind("email") %>'></asp:Label>
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                         <asp:TextBox ID="txtgvemail" runat="server" Text='<%#Bind("email") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Mobile NO">
     <ItemTemplate>
         <asp:Label ID="lblgvphno" runat="server" Text='<%#Bind("Mobileno") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
          <asp:TextBox ID="txtgvphno" runat="server" Text='<%#Bind("Mobileno") %>'></asp:TextBox>
     </EditItemTemplate>
 </asp:TemplateField>
                                <asp:TemplateField HeaderText="Actions">
                                    <ItemTemplate>
                                        <asp:Button ID="gvbtnedit" runat="server" Text="Edit" CommandName="Edit" />
                                        <asp:Button ID="gvbtndelete" runat="server" Text="Delete" CommandName="Delete" />
                                    </ItemTemplate>
                                    <EditItemTemplate>
                                         <asp:Button ID="gvbtnupdate" runat="server" Text="Update" CommandName="Update" />
                                         <asp:Button ID="gvbtncancel" runat="server" Text="Cancel" CommandName="Cancel" />
                                    </EditItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
