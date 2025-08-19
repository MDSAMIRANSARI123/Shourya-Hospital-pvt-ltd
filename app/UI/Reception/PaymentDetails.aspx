<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="PaymentDetails.aspx.cs" Inherits="UI_Reception_PaymentDetails" %>
<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div>
 <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
 </asp:ToolkitScriptManager>
</div> 
 <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>      

 <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Payment Details
        </h2>
           <hr />
    <table width="100%" border="0" cellspacing="0" cellpadding="0" class="table-style"> 
             <tr>                  
            <td width="25%" align="left">               
                
               
                </td>
            <td width="25%" align="left" >
                                                                                  
            
               <span style="color:Red">*</span>
                
                <asp:Label ID="Label3" runat="server" Text="Search by Invoice Number"></asp:Label>
                <br />
                <asp:TextBox ID="txtinvoice" AutoPostBack="true" runat="server" 
                    CssClass="textdrop" Width="90%" ontextchanged="txtinvoice_TextChanged">
                </asp:TextBox>
                <asp:AutoCompleteExtender ID="txtinvoice_AutoCompleteExtender" runat="server" 
       Enabled="True" ServicePath="~/NBFCWebService.asmx" ServiceMethod="GetInvoice" MinimumPrefixLength="1" TargetControlID="txtinvoice">
    </asp:AutoCompleteExtender>

                                                                                  
            
               
                
            </td>
            <td width="25%" align="left"> 
                                                                                 
            
               <span style="color:Red">*</span>
                
                <asp:Label ID="Label1" runat="server" Text="Search by Mobile No"></asp:Label>
              <br />
                    <asp:TextBox ID="txtType" runat="server" CssClass="textdrop" Width="90%" 
             AutoPostBack ="true" ontextchanged="txtType_TextChanged"  ></asp:TextBox>
                    <asp:AutoCompleteExtender ID="txtType_AutoCompleteExtender" runat="server" 
       Enabled="True" ServicePath="~/NBFCWebService.asmx" ServiceMethod="GetName" MinimumPrefixLength="1" TargetControlID="txtType">
    </asp:AutoCompleteExtender>

                                                                                  
            
                 <br />
                                                     
                <br />
            
                
            </td>
                                                     
                
              
            
            <td width="25%" align="left">
                    <asp:Button ID="btnView" runat="server" Text="Show"
                     CssClass="normal-button" Width="100px" ValidationGroup="show"
                    ToolTip="View Details" onclick="btnView_Click" /> 
                                                 
                 <br />
            
                 </td>
                                               </tr>
       
                   
       
        </table>

</div>
 <div class="heading"> 
        Details</div>
        
         <asp:ImageButton ID="ImgBtnPrint" runat="server" Height="30px" CssClass="ExportBtn65"
            ImageUrl="images/print_icon.gif" Width="30px" onclick="ImgBtnPrint_Click" />
            &nbsp;&nbsp;
         <asp:ImageButton ID="ImgBtnExcel" runat="server" Height="30px" 
            ImageUrl="images/excel_icon.gif" Width="30px" onclick="ImgBtnExcel_Click" />
            <br />
  <cc1:exportpanel id="ExportPanel1" runat="server"  BorderWidth="1px"
					BorderStyle="Dotted">
        <asp:Panel ID="Panel1" runat="server" >
        
   <div>                  
        
         <%--   <div class="heading"> 
        Search</div>--%>
           
           <table width="100%" border="0" cellspacing="0" cellpadding="0" class="table-style"> 
           
           <tr>
           <td width="95%">
           <asp:GridView ID="gvShow" runat="server" AutoGenerateColumns="False" Width="100%" CssClass="table-style"
           AllowPaging="True"
           EmptyDataText="No record(s) Found"  BackColor="White" BorderColor="#999999" 
                    BorderStyle="Solid" BorderWidth="1px" GridLines="Both" 
        ForeColor="Black" CellPadding="3" 
        onpageindexchanging="gvShow_PageIndexChanging" PageSize="50" >

    <Columns>
          
        
            <asp:TemplateField HeaderText="Payment Date">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("PaymentDate") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblModelNo" runat="server" Text='<%# Bind("PaymentDate") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
      
          <asp:TemplateField HeaderText="Bank Name">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("BankName") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblItemGroupName" runat="server" Text='<%# Bind("BankName") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
         <asp:TemplateField HeaderText="Cheque No.">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("ChequeNo") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblItemTypeName" runat="server" Text='<%# Bind("ChequeNo") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
        
         <asp:TemplateField HeaderText="Cheque Date">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("ChequeDate") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblManufactureName" runat="server" Text='<%# Bind("ChequeDate") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
        
          <asp:TemplateField HeaderText="Bank Amount">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("BankAmount") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblManufactureName" runat="server" Text='<%# Bind("BankAmount") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
          <asp:TemplateField HeaderText="Cash Amount">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("CashAmount") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblManufactureName" runat="server" Text='<%# Bind("CashAmount") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
          <asp:TemplateField HeaderText="Total Amount">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("TotalAmount") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblManufactureName" runat="server" Text='<%# Bind("TotalAmount") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
          <asp:TemplateField HeaderText="Remarks">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("Remarks") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblManufactureName" runat="server" Text='<%# Bind("Remarks") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
        
        
    </Columns>
    
                    <FooterStyle BackColor="#CCCCCC" />
                    <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#ED7912" Font-Bold="True" ForeColor="White"  />


</asp:GridView>
           
           </td>
           
          
           
           </tr>
           </table>         

  </div>
  </asp:Panel>
  </cc1:exportpanel>
   </ContentTemplate>
         <Triggers>
<asp:PostBackTrigger ControlID="ImgBtnPrint" />
<asp:PostBackTrigger ControlID="ImgBtnExcel" />
</Triggers>
</asp:UpdatePanel>
</asp:Content>

