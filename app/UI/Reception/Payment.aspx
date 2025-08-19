<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" EnableEventValidation="false" CodeFile="Payment.aspx.cs" Inherits="UI_Reception_Payment" %>

<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script language="javascript" type="text/javascript">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : event.keyCode
            if (charCode > 31 && charCode != 45 && charCode != 40 && charCode != 46 && charCode != 41 && (charCode <
48 || charCode > 57))
                return false;

            return true;
        }     
   </script>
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
            IPD Patient Details
        </h2>
           <hr />
<div id="customer" runat="server">
<table width="100%" class="table-style">
        <tr>
         <td width="20%" align="right">
               
               <asp:Label ID="Label1" runat="server" Text="Patient Mobile:"></asp:Label>
               
            </td>
            <td width="30%" align="right">
                <asp:TextBox ID="txtType" runat="server" CssClass="textdrop" Width="90%" 
             AutoPostBack ="true" ontextchanged="txtType_TextChanged"  ></asp:TextBox>
                    <asp:AutoCompleteExtender ID="txtType_AutoCompleteExtender" runat="server" 
       Enabled="True" ServicePath="~/NBFCWebService.asmx" ServiceMethod="GetName" MinimumPrefixLength="1" TargetControlID="txtType">
    </asp:AutoCompleteExtender>
     
            </td>
            <td width="50%" align="left">
                 &nbsp;</td>
            
        </tr>
        </table>

</div>

<div>
<asp:GridView ID="gvShow" runat="server" AutoGenerateColumns="False" Width="100%" CssClass="table-style"
           EmptyDataText="No record Found"  BackColor="White" BorderColor="#999999" 
                    BorderStyle="Solid" BorderWidth="1px" GridLines="Both" 
        ForeColor="Black" CellPadding="3" PageSize="20" >



    <Columns>
        <asp:TemplateField HeaderText="Click">           
            <ItemTemplate>
                <asp:CheckBox ID="cbId" runat="server"  AutoPostBack="true"
                    oncheckedchanged="cbId_CheckedChanged"  />
            </ItemTemplate>
        </asp:TemplateField>
         <asp:templatefield headertext="Payment Amount">
               <itemtemplate>
                <asp:textbox id="txtPayAmount"  runat="server" AutoPostBack="True"  onkeypress="return isNumberKey(event);" ontextchanged="txtPayAmount_TextChanged"  CssClass="input-type-text"> </asp:textbox>
               </itemtemplate>
              </asp:templatefield>
        
         <asp:TemplateField HeaderText="Bill Amount">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("DueAmount") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblBillValue" runat="server" Text='<%# Bind("DueAmount") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
          <asp:TemplateField HeaderText="NetAmount">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("NetAmount") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblnetAmount" runat="server" Text='<%# Bind("NetAmount") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:TemplateField HeaderText="Invoice No">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("InvoiceNo") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblBillNo" runat="server" Text='<%# Bind("InvoiceNo") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
         <asp:TemplateField HeaderText="Invoice Date">
            <EditItemTemplate>
                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("PInvoiceDate") %>'></asp:TextBox>
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Label ID="lblPInvoiceDate" runat="server" Text='<%# Bind("PInvoiceDate") %>'></asp:Label>
            </ItemTemplate>
        </asp:TemplateField>
       
            
           
            
    </Columns>
    
                    <FooterStyle BackColor="#CCCCCC" />
                    <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                    <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#ED7912" Font-Bold="True" ForeColor="White"  />


</asp:GridView>
<div>

</div>
</div>
   <asp:Panel ID="searchPannel" runat="server" ScrollBars="Auto">
 </asp:Panel>
 
  <div class="table-section">
           <table width="100%" border="0" cellspacing="0" cellpadding="0" class="table-style"> 
      
                         <tr >
                                    <td align="right" width="15%">
                                       <asp:Label ID="Label7" runat="server" Text="Total Payment Amount :"></asp:Label> 
                                        <asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label>
                                        
                                    </td>
                                    <td align="left" width="20%"> 
                                        &nbsp;</td>
                                    <td width="20%" align="left">
                                        &nbsp;</td>
                                    <td width="20%" align="left">
                                        &nbsp;</td>
                                   
                                </tr>                        
                                                
                         <tr>
                             <td align="left" width="15%">
                                 <asp:Label ID="lblGLSType" runat="server" Text="Bank Name" ToolTip="Bank Name"></asp:Label>
                             </td>
                             <td align="left" width="20%">
                                 
                             <asp:TextBox ID="ddlbank" runat="server" AutoPostBack="True" CssClass="textdrop" Width="100%" style="text-align:left" ToolTip="BAnk Name"  >
                                  </asp:TextBox>
                             </td>
                             <td align="left" width="20%">
                                 <asp:Label ID="lblChequeAmount" runat="server" Text="Cheque Amount" 
                                     ToolTip="Cheque Amount"></asp:Label>
                             </td>
                             <td align="left" width="20%">
                                 <asp:TextBox ID="txtChequeAmount" runat="server" AutoPostBack="True" 
                                     CssClass="textfield" onblur="if(this.value=='')this.value=this.defaultValue;" 
                                     onfocus="if(this.value==this.defaultValue)this.value='';" 
                                     onkeypress="return isNumeric(event);" 
                                     ontextchanged="txtChequeAmount_TextChanged" style="text-align:right" 
                                     ToolTip="Cheque Number" Value="0.00" Width="70%"></asp:TextBox>
                                 <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" 
                                     ControlToValidate="txtChequeAmount" ErrorMessage="Invalid" 
                                     ValidationExpression="^[0-9]\d*(?:\.\d{1,2})?$" ValidationGroup="save"></asp:RegularExpressionValidator>
                             </td>
                         </tr>
                                                
                            <tr >
                                <td align="left" width="15%">
                                    <asp:Label ID="lblChequeNo" runat="server" Text="Cheque No." 
                                        ToolTip="Cheque No."></asp:Label>
                                </td>
                                <td align="left" width="20%"><%--ontextchanged="txtGrams_TextChanged"--%>
                                    <asp:TextBox ID="txtChequeNo" runat="server"  CssClass="textfield"
                                        onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                       style="text-align:left" 
                                        ToolTip="Cheque Number" Value="" Width="85%"></asp:TextBox>
                                    </td>
                                <td width="20%" align="left">
                                    <asp:Label ID="lblChequeNo0" runat="server" Text="Cheque Date" 
                                        ToolTip="Cheque Date"></asp:Label>
                                </td>
                                <td align="left" width="20%"><%--ontextchanged="txtGrams_TextChanged" --%>
                                    <asp:TextBox ID="txtCDate" runat="server" CssClass="textfield" 
                                        ValidationGroup="ss"></asp:TextBox>
                                    <asp:CalendarExtender ID="txtCDate_CalendarExtender" runat="server" 
                                        Enabled="True" Format="dd/MM/yyyy" TargetControlID="txtCDate">
                                    </asp:CalendarExtender>
                                    <span class="color">
                                    <br />
                                    [ DD/MM/YYYY ]</span>
                                    <br />
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator4" runat="server" 
                                        ControlToValidate="txtCDate" ErrorMessage="Invalid Date Format" 
                                        SetFocusOnError="True" 
                                        ValidationExpression="^(((((0[1-9])|(1\d)|(2[0-8]))\/((0[1-9])|(1[0-2])))|((31\/((0[13578])|(1[02])))|((29|30)\/((0[1,3-9])|(1[0-2])))))\/((20[0-9][0-9])|(19[0-9][0-9])))|((29\/02\/(19|20)(([02468][048])|([13579][26]))))$ " 
                                        ValidationGroup="ss">
                 </asp:RegularExpressionValidator>
                                    </td>
                               
                            </tr>
                                                              
                         <tr >
                                    <td align="left" width="15%">
                                       
                                        <asp:Label ID="lblCash" runat="server" Text="Cash Amount" ToolTip="Cash Amount"></asp:Label>
                                    </td>
                                    <td align="left" width="20%"> 
                                        <asp:TextBox ID="txtCash" runat="server" AutoPostBack="True" 
                                            CssClass="textfield" onblur="if(this.value=='')this.value=this.defaultValue;" 
                                            onfocus="if(this.value==this.defaultValue)this.value='';" 
                                            onkeypress="return isNumeric(event);" ontextchanged="txtCash_TextChanged" 
                                            style="text-align:right" ToolTip="Cash Amount" Value="0.00" Width="70%"></asp:TextBox>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" 
                                            ControlToValidate="txtCash" ErrorMessage="Invalid" 
                                            ValidationExpression="^[0-9]\d*(?:\.\d{1,2})?$" ValidationGroup="save"></asp:RegularExpressionValidator>
                                        </td>
                                    <td width="20%" align="left">
                                        <asp:Label ID="Label4" runat="server" Text="Total Payment Value"></asp:Label>
                                    </td>
                                    <td align="left" width="20%">
                                        <asp:Label ID="txtTotalPaymentValue" runat="server" Text="0.00" Width="80%"></asp:Label>
                                    </td>
                                    
                                                              
                         <tr>
                             <td align="left" width="15%">
                                 <asp:Label ID="lblCash0" runat="server" Text="Remarks" ToolTip="Cash Amount"></asp:Label>
                             </td>
                             <td align="left" width="20%">
                                 <asp:TextBox ID="txtRemks" runat="server" CssClass="normal-textarea" 
                                     TextMode="MultiLine" Width="85%"></asp:TextBox>
                             </td>
                             <td align="right" width="20%">
                                 <asp:Button ID="btnSave" runat="server" CssClass="normal-button" 
                                     Font-Bold="True" onclick="btnSave_Click" Text="Save" ToolTip="Save the Details" 
                                     ValidationGroup="save" Width="100px" />
                             </td>
                             <td align="left" width="20%">
                                 <asp:Label ID="lblShow" runat="server" Font-Bold="true" ForeColor="Red" Text=""></asp:Label>
                             </td>
                         </tr>
                         <tr>
                             <td colspan="4">
                                 &nbsp;</td>
                         </tr>
                                                              
                        </table>
                  
  </div>
                  </ContentTemplate>
                        </asp:UpdatePanel>
    
                        <div>
                            <asp:HiddenField ID="HiddenField1" runat="server" />
                        </div>
    
    </div>
</asp:Content>

