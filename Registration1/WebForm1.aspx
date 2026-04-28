<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Registration1.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            first Name <asp:TextBox ID="txtfname" runat="server"></asp:TextBox><br />
<asp:RequiredFieldValidator ID="Rfvfname" runat="server" ControlToValidate="txtfname" ForeColor="Red" ErrorMessage="pls enter fist name">

</asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="Revfname" runat="server" ControlToValidate="txtfname" ValidationExpression="^[a-zA-Z]+$" ErrorMessage="Only Alphabets allowed" ForeColor="Orange">

 </asp:RegularExpressionValidator><br />
         
             last Name <asp:TextBox ID="txtname" runat="server"></asp:TextBox><br />
<asp:RequiredFieldValidator ID="rfvname" runat="server" ControlToValidate="txtname" ForeColor="Red" ErrorMessage="pls enter last name">

</asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="revname" runat="server" ControlToValidate="txtname" ValidationExpression="^[a-zA-Z]+$" ErrorMessage="Only Alphabets allowed" ForeColor="Orange">

 </asp:RegularExpressionValidator><br />

         email<asp:TextBox ID="txtemail" runat="server" ></asp:TextBox><br />
            <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtemail" ErrorMessage="pls enter email" ForeColor="Red">

            </asp:RequiredFieldValidator>

     <asp:RegularExpressionValidator ID="revemail" runat="server" ControlToValidate="txtemail" ValidationExpression="^[a-zA-Z0-9 ]+@[a-zA-Z0-9]+.[a-zA-Z]{3}$" ErrorMessage="pls enter valid email" ForeColor="Orange">
       
            </asp:RegularExpressionValidator><br />
            gender<asp:RadioButtonList ID="radiogen" runat="server">
                <asp:ListItem Value="">-select-</asp:ListItem>
                <asp:ListItem Value="male">male</asp:ListItem>
                <asp:ListItem Value="female">female</asp:ListItem>
                  </asp:RadioButtonList>
            <asp:RequiredFieldValidator ID="rfvgen" runat="server" ControlToValidate="radiogen" ErrorMessage="pls select gender" ForeColor="Red">

            </asp:RequiredFieldValidator><br />
            date of birth<asp:TextBox ID="txtdob" runat="server" TextMode="Date" ></asp:TextBox><br />
            <asp:RequiredFieldValidator ID="rfvdob" runat="server" ControlToValidate="txtdob" ErrorMessage="pls enter dob" ForeColor="Red">
                </asp:RequiredFieldValidator><br />
            course<asp:DropDownList ID="ddlcourse" runat="server">
                <asp:ListItem Value="">-select-</asp:ListItem>
                <asp:ListItem Value=".net">.net</asp:ListItem>
                <asp:ListItem Value="java">java</asp:ListItem>
                <asp:ListItem Value="python">python</asp:ListItem>
                  </asp:DropDownList>
            <asp:RequiredFieldValidator ID="rfvcourse" runat="server" ControlToValidate="ddlcourse" ErrorMessage="pls selct course" ForeColor="Red">

            </asp:RequiredFieldValidator><br />
            password<asp:TextBox ID="txtpass" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvpass" runat="server" ControlToValidate="txtpass" ErrorMessage="pls enter password" ForeColor="Red">

            </asp:RequiredFieldValidator><br />
            confirm password<asp:TextBox ID="txtcpass" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvcpass" runat="server" ControlToValidate="txtcpass" ErrorMessage="plas enter confirm password" ForeColor="Red">

            </asp:RequiredFieldValidator>
            <asp:CompareValidator ID="cvpass" runat="server" ControlToValidate="txtcpass" ControlToCompare="txtpass" ErrorMessage="passowrd not matched pls try again" ForeColor="Orange">

            </asp:CompareValidator><br />
          select hobbies  <asp:CheckBoxList ID="chkhabbies" runat="server">
                <asp:ListItem Value="playing">playing</asp:ListItem>
                <asp:ListItem Value="reading">reading</asp:ListItem>
                <asp:ListItem Value="traveling">Traveling</asp:ListItem>
                <asp:ListItem Value="watching movies">watching movies</asp:ListItem>
            </asp:CheckBoxList>

            phone no<asp:TextBox ID="txtphn" runat="server"></asp:TextBox><br />
            <asp:RequiredFieldValidator ID="rfvphn" runat="server" ControlToValidate="txtphn" ForeColor="Red" ErrorMessage="pls enter phone number">

        </asp:RequiredFieldValidator>
           
     <asp:RegularExpressionValidator ID="revphn" runat="server" ControlToValidate="txtphn" ValidationExpression="^[0-9]{10}$" ErrorMessage="pls enter 10 digits only" ForeColor="Orange">
       
            </asp:RegularExpressionValidator><br />

         address<asp:TextBox ID="txtadd" runat="server"></asp:TextBox><br />

            <asp:RequiredFieldValidator ID="Rfvadd" runat="server" ControlToValidate="txtadd" ForeColor="Red" ErrorMessage="pls enter Address">

</asp:RequiredFieldValidator>
 <asp:RegularExpressionValidator ID="Revadd" runat="server" ControlToValidate="txtadd" ValidationExpression="^[a-zA-z]+$" ErrorMessage="Only Alphabets allowed" ForeColor="Orange">

 </asp:RegularExpressionValidator><br />
     <asp:Button ID="btninsert" runat="server" Text="Insert" OnClick="btninsert_Click" />
    <%--<asp:Button ID="btnupdate" runat="server" Text="Update" OnClick="btnupdate_Click" />
    <asp:Button ID="btndelete" runat="server" Text="Delete" OnClick="btndelete_click" /><br />--%>
  <%--serch here  <asp:TextBox ID="txtserach" runat="server"  ></asp:TextBox><br />
        <asp:Button ID="btnsearch" runat="server" Text="Search" OnClick="btnsearch_Click" />--%>

           <asp:GridView ID="grid1" runat="server" AllowPaging="true" OnPageIndexChanging="grid1_pageindexchanging"
     AutoGenerateColumns="false" PageSize="2" OnRowEditing="grid1_RowEditing"
     OnRowUpdating="grid1_RowUpdating" OnRowCancelingEdit="grid1_RowCancelEdit" DataKeyNames="pid" OnRowDeleting="grid1_RowDeleting">
     <Columns>
         <asp:TemplateField HeaderText="fistname">
             <ItemTemplate>
                 <asp:Label ID="lblfistname" runat="server" Text= '<%#Bind("fistname") %>'></asp:Label>
             </ItemTemplate>
             <EditItemTemplate>
                 <asp:TextBox ID="txtfistname" runat="server" Text='<%#Bind("fistname") %>'></asp:TextBox>
             </EditItemTemplate>

         </asp:TemplateField>
          <asp:TemplateField HeaderText="lastname">
     <ItemTemplate>
         <asp:Label ID="lbllastname" runat="server" Text= '<%#Bind("lastname") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtlastname" runat="server" Text='<%#Bind("lastname") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="email">
     <ItemTemplate>
         <asp:Label ID="lblemail" runat="server" Text= '<%#Bind("email") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtemail" runat="server" Text='<%#Bind("email") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="phone">
     <ItemTemplate>
         <asp:Label ID="lblphone" runat="server" Text= '<%#Bind("phn") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtphone" runat="server" Text='<%#Bind("phn") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="address">
     <ItemTemplate>
         <asp:Label ID="lbladdress" runat="server" Text= '<%#Bind("address") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtaddress" runat="server" Text='<%#Bind("address") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="Gender">
     <ItemTemplate>
         <asp:Label ID="lblgender" runat="server" Text= '<%#Bind("gender") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtgender" runat="server" Text='<%#Bind("gender") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="DOB">
     <ItemTemplate>
         <asp:Label ID="lbldob" runat="server" Text= '<%#Bind("dob") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtdob" runat="server" Text='<%#Bind("dob") %>'></asp:TextBox>
     </EditItemTemplate>


 </asp:TemplateField>
          <asp:TemplateField HeaderText="Course">
     <ItemTemplate>
         <asp:Label ID="lblcourse" runat="server" Text= '<%#Bind("course") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtcourse" runat="server" Text='<%#Bind("course") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="password">
     <ItemTemplate>
         <asp:Label ID="lblpassword" runat="server" Text= '<%#Bind("password") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtpassword" runat="server" Text='<%#Bind("password") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="ConfirmPassword">
     <ItemTemplate>
         <asp:Label ID="lblcpassword" runat="server" Text= '<%#Bind("cpassword") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txtcpassword" runat="server" Text='<%#Bind("cpassword") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
          <asp:TemplateField HeaderText="Hobbies">
     <ItemTemplate>
         <asp:Label ID="lblhabbies" runat="server" Text= '<%#Bind("habbies") %>'></asp:Label>
     </ItemTemplate>
     <EditItemTemplate>
         <asp:TextBox ID="txthabbies" runat="server" Text='<%#Bind("habbies") %>'></asp:TextBox>
     </EditItemTemplate>

 </asp:TemplateField>
              <asp:TemplateField HeaderText="Action">
       <ItemTemplate>
              <asp:Button ID="btnedit" runat="server" Text="Edit" CommandName="Edit" />
            <asp:Button ID="btndelete" runat="server" Text="Delete" CommandName="Delete" />
           </ItemTemplate>
                  <EditItemTemplate>
       
                           <asp:Button ID="btnupdate" runat="server" Text="Update" CommandName="Update" />
                           <asp:Button ID="btncancel" runat="server" Text="Cancel" CommandName="Cancel" />
                  </EditItemTemplate>
           
 </asp:TemplateField>

         

         </Columns>
                 
         </asp:GridView>

        </div>
    </form>
</body>
</html>
