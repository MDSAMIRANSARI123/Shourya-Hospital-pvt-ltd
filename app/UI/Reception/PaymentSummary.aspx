<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="PaymentSummary.aspx.cs" Inherits="UI_Reception_PaymentSummary" %>

<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>
<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
</asp:ToolkitScriptManager>
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        <h2>Payment Summary</h2>
                    <hr />
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
    <table width="96%" border="0" cellspacing="0" cellpadding="0" class="table-style"> 
             <tr>
              <td width="24%" align="left"> 
                &nbsp;&nbsp;
                                                     
                <asp:Label ID="Label4" runat="server" Text=" Search by invoice"></asp:Label>
                <asp:TextBox ID="txtinvoice" AutoPostBack="true" runat="server" 
                    CssClass="textdrop" Width="90%" ontextchanged="txtinvoice_TextChanged">
                </asp:TextBox>
                <asp:AutoCompleteExtender ID="txtinvoice_AutoCompleteExtender" runat="server" 
       Enabled="True" ServicePath="~/NBFCWebService.asmx" ServiceMethod="GetInvoice" MinimumPrefixLength="1" TargetControlID="txtinvoice">
    </asp:AutoCompleteExtender>

      
                  <br />
            </td>
            <td width="24%" align="left">
                                                     
             
                 <br />
            
                 </td>
                                             
            <td width="24%" align="left">     
                 <asp:Label ID="Label1" runat="server" Text=" Search by Mobile"></asp:Label>
                    <br />
                     <asp:TextBox ID="txtType" runat="server" CssClass="textdrop" Width="90%" 
             AutoPostBack ="true" ontextchanged="txtType_TextChanged"  ></asp:TextBox>
                    <asp:AutoCompleteExtender ID="txtType_AutoCompleteExtender" runat="server" 
       Enabled="True" ServicePath="~/NBFCWebService.asmx" ServiceMethod="GetName" MinimumPrefixLength="1" TargetControlID="txtType">
    </asp:AutoCompleteExtender>

      
            
                </td>
            <td width="24%" align="left" >
                 
                <br />
            
               
                
            </td>
                              </tr>
       
             <tr> 
                 
            <td width="24%" align="left">               
                &nbsp;</td>
            <td width="25%" align="right" >
                <%--<asp:Button ID="btnView" runat="server" Text="Show"
                     CssClass="normal-button" Width="100px" ValidationGroup="show"
                    ToolTip="View Details" onclick="btnView_Click" />--%> 
                
            </td>
            <td width="24%" align="left"> 
                      &nbsp;</td>
            <td width="24%" align="left">
                 &nbsp;</td>
                                               </tr>
       
      
       
        </table>



   <asp:ImageButton ID="ImgBtnPrint" runat="server" Height="30px" CssClass="ExportBtn65"
            ImageUrl="../Images/print_icon.gif" Width="30px" onclick="ImgBtnPrint_Click" />
            &nbsp;&nbsp;
         <asp:ImageButton ID="ImgBtnExcel" runat="server" Height="30px" 
            ImageUrl="../Images/excel_icon.gif" Width="30px" onclick="ImgBtnExcel_Click" />
            <br />
  <cc1:exportpanel id="ExportPanel1" runat="server"  BorderWidth="1px"
					BorderStyle="Dotted">
        <asp:Panel ID="Panel1" runat="server" ScrollBars="Auto" Width="90%" style="padding:20px">
   <div>                  
                            
        <asp:GridView ID="gvList" runat="server" AllowPaging="false"  OnRowDataBound="gvList_RowDataBound"
            AllowSorting="false" AutoGenerateColumns="False"
            BackColor="White" BorderColor="#E7E7FF" BorderStyle="Solid" BorderWidth="2px"
             EmptyDataText="No record(s) found" CssClass="table-style" Width="100%"
            Font-Bold="True" GridLines="Both" ShowFooter="true" FooterStyle-BackColor="#E7E7FF" FooterStyle-Font-Bold="true"
           >
            <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
            <Columns>
              <asp:TemplateField HeaderText="Invoice No." HeaderStyle-HorizontalAlign="Left" 
                    >
                    <ItemTemplate>
                     

                        <asp:Label ID="lblItemGroupName" runat="server" Text='<%# Bind("invoiceNo") %>'></asp:Label>
                   
                    </ItemTemplate>
                  
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                
                
                  <asp:TemplateField HeaderText="PatientName" HeaderStyle-HorizontalAlign="Left" 
                   >
                    <ItemTemplate>
                        <asp:Label ID="lbluserName" runat="server" Text='<%# Bind("VendorName") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                        
                <asp:TemplateField HeaderText="Address" HeaderStyle-HorizontalAlign="Left" >
                    <ItemTemplate>
                        <asp:Label ID="lblSerialNo" runat="server" Text='<%# Bind("VendorAddr") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                           
                 <asp:TemplateField HeaderText="Mobile No." HeaderStyle-HorizontalAlign="Left" 
                   >
                    <ItemTemplate>
                        <asp:Label ID="lblModelNo" runat="server" Text='<%# Bind("VendorPhnNo") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>                
                
                
                 <asp:TemplateField HeaderText="Invoice Date" HeaderStyle-HorizontalAlign="Left" 
                   >
                    <ItemTemplate>
                        <asp:Label ID="lblItemTypeName" runat="server" Text='<%# Bind("PInvoiceDate") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
           
                 <asp:TemplateField HeaderText="Net Bill Amount" HeaderStyle-HorizontalAlign="Left" 
                   >
                    <ItemTemplate>
                        <asp:Label ID="lblNetAmount" runat="server" Text='<%# Bind("NetAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="Payment Amount" HeaderStyle-HorizontalAlign="Left" 
                 >
                    <ItemTemplate>
                        <asp:Label ID="lblPaymentAmount" runat="server" Text='<%# Bind("PaymentAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="Due Amount" HeaderStyle-HorizontalAlign="Left" 
                  >
                    <ItemTemplate>
                        <asp:Label ID="lblDueAmount" runat="server" Text='<%# Bind("DueAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                
                
              
                
            </Columns>
            <FooterStyle BackColor="#5B022E" ForeColor="#FFFFFF" />
            <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" />
            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
            <HeaderStyle BackColor="#383F3F" Font-Bold="True" ForeColor="#F7F7F7" />
            <AlternatingRowStyle BackColor="#F7F7F7" />
        </asp:GridView>
    </div>
    </asp:Panel>
    </cc1:exportpanel>
                             <hr />
                               <hr />
                             <div class="row">
                                 <div class="col-md-8">&nbsp;</div>
                                  <div class="col-md-4">
                                       <p style="text-align:right"><b>Net Bill Amount :</b> <asp:Label runat="server" ID="txtnetbillamount"></asp:Label></p>
                                      <hr />
                                       <p style="text-align:right"><b>Paid Amount :</b> <asp:Label runat="server" ID="txtpaidamount"></asp:Label> </p>
                                      <hr />
                                       <p style="text-align:right"><b>Due Amount :</b> <asp:Label runat="server" ID="txtdueamount"></asp:Label> </p>
                                    
                                  </div>
                             </div>
  </div>
                </div>
            </div>
         </div>
    

</asp:Content>

