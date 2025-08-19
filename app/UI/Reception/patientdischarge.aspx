<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="patientdischarge.aspx.cs" Inherits="UI_Reception_patientdischarge" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>
<%@ Register TagPrefix="uc" Namespace="Controls" %>
<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div>
 <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
 </asp:ToolkitScriptManager>
</div>
  <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
             Discharge Patient Details
        </h2>
           <hr />
           <div class="row">
               <div class="col-md-6">
                    <b>  Search By Date</b>
         <asp:TextBox ID="txtpurdate" runat="server"  CssClass="form-control"></asp:TextBox>
    <asp:CalendarExtender ID="txtpurdate_CalendarExtender" runat="server" 
                                        Enabled="True" Format="dd/MM/yyyy" TargetControlID="txtpurdate">
                                    </asp:CalendarExtender>
                                     <br />
                                      <span class="color">[ DD/MM/YYYY ]</span> <br />
                                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" 
                                            runat="server" 
                                            ValidationExpression="^(((((0[1-9])|(1\d)|(2[0-8]))\/((0[1-9])|(1[0-2])))|((31\/((0[13578])|(1[02])))|((29|30)\/((0[1,3-9])|(1[0-2])))))\/((20[0-9][0-9])|(19[0-9][0-9])))|((29\/02\/(19|20)(([02468][048])|([13579][26]))))$ "
                                             ControlToValidate="txtpurdate" ValidationGroup="save"
                 ErrorMessage="Invalid Date Format" SetFocusOnError="True"> </asp:RegularExpressionValidator>
               </div>
               <div class="col-md-2">
                   <br />
                    <asp:Button ID="btnsearch" runat="server" Text="Search" CssClass="btn btn-success" ToolTip="View Details" onclick="btnsearch_Click"  />
               </div>
           </div>
        
         

<asp:Panel ID="Panel3" runat="server" ScrollBars="Auto" Width="100%">

  <asp:GridView ID="gvList" runat="server" AllowPaging="True" 
            AllowSorting="false" AutoGenerateColumns="False"
            BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px"
            CellPadding="3" EmptyDataText="No record(s) found"   onpageindexchanging="gvList_PageIndexChanging" PageSize="10000"
        CssClass="table-style" Width="100%"
            Font-Bold="True"  
            >

             
            <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
            <Columns>
            
                
                
               
             <asp:TemplateField HeaderText="Discharge No " HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                       <a   href="DischargeDetail.aspx?rstid=<%#Eval("InvoiceNo") %>">
                        <asp:Label ID="lblUserName" runat="server" Text='<%# Bind("InvoiceNo") %>'></asp:Label>
                        </a>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                  
                <asp:TemplateField HeaderText="Ipd NO" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblIPdNo" runat="server" Text='<%# Bind("IPDCode") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                 
                <asp:TemplateField HeaderText="Patient Name" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblPatientName" runat="server" Text='<%# Bind("PatientName") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                   <asp:TemplateField HeaderText="Mobile No" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblMobileNo" runat="server" Text='<%# Bind("MobileNo") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                     <asp:TemplateField HeaderText="Address" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("Address") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                <asp:TemplateField HeaderText="Discharge Date" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblRegisterationDate" runat="server" Text='<%# Bind("DischargeDate") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                
                  
                
            </Columns>
            <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
            <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" />
            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
            <HeaderStyle BackColor="#383F3F" Font-Bold="True" ForeColor="#F7F7F7" />
            <AlternatingRowStyle BackColor="#F7F7F7" />
        </asp:GridView>                      
                       
                  
                    </asp:Panel>   
</div>
      </div>
      </div>
            </div>
      </div>
    


</asp:Content>

