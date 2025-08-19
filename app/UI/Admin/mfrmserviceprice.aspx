<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Admin/admin.master" AutoEventWireup="true" CodeFile="mfrmserviceprice.aspx.cs" Inherits="UI_Admin_mfrmserviceprice" %>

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
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
            Add New Service
        </h2>
           <hr />
                             <div class="row">
                                 <div class="col-md-4">
                                       <div class="row">

                 <b>Service Type</b>
                 <asp:DropDownList runat="server" ID="servicetypeddl" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="servicetypeddl_SelectedIndexChanged"></asp:DropDownList>
                      <br />

                  <b>Service Name</b>
                 <asp:DropDownList runat="server" ID="serviceddl" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="serviceddl_SelectedIndexChanged"></asp:DropDownList>
                                           <br />
                  <b>Service Code</b>
                  <asp:Label runat="server" ID="serviucelbl" CssClass="form-control"></asp:Label>       
                                           <br />          
                  <b>Price</b>
                  <asp:TextBox runat="server" ID="pricetxt" CssClass="form-control" onblur="if(this.value=='')this.value=this.defaultValue;" onfocus="if(this.value==this.defaultValue)this.value='';" onkeypress="return isNumberKey(event);"  style="text-align:right" ToolTip="Price" Value="0.00"></asp:TextBox>
                <b>
                    <br />
                </b>
               <div class="row">
                   <div class="col-md-6">&nbsp;</div>
                   <div class="col-md-2"><asp:Button ID="btnsave" runat="server" Text="Save" CssClass="btn-success" onclick="btnsave_Click" /></div>
                     <div class="col-md-2"><asp:Button ID="btnupdate" runat="server" Text="Update" CssClass="btn-success" onclick="btnupdate_Click" /></div>
               </div>
            </div>
                                   </div>
                             
                      
                                 <div class="col-md-8">
                                     <div class="row">
                                         <div class="col-md-12">
                                             <asp:Panel runat="server" ID="panelgv" Width="100%">
                                             <asp:GridView ID="gvList" runat="server" AllowPaging="True" 
            AllowSorting="false" AutoGenerateColumns="False"
            BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px"
            CellPadding="3" EmptyDataText="No record(s) found" CssClass="table-style" Width="100%"
            Font-Bold="True"
            onpageindexchanging="gvList_PageIndexChanging" PageSize="30">
            <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
            <Columns>
                <asp:TemplateField HeaderText="Edit" HeaderStyle-Width="60px">
                    <ItemTemplate>
                        <center>
                            <asp:Button ID="edit" runat="server" Text="Edit" Width="60px" CssClass= "btn-success" OnClick="edit_Click"
                                ToolTip="Edit this records" />
                        </center>
                    </ItemTemplate>
                    <HeaderStyle Width="100px"></HeaderStyle>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Delete" HeaderStyle-HorizontalAlign="Left"   Visible="false"
                    HeaderStyle-Width="60px" HeaderStyle-CssClass="hideColumn" ItemStyle-CssClass="hideColumn">
                    <ItemTemplate>
                        <center>
                            <asp:Button ID="delete" runat="server" Width="60px" Text="Delete" CssClass="btn-success" OnClick="delete_Click"
                                OnClientClick="return confirm(&quot;Are you sure to delete this record ? &quot;)"
                                ToolTip="Delete this records" />
                        </center>
                    </ItemTemplate>                   
                     <HeaderStyle HorizontalAlign="Left" />
                    <ItemStyle CssClass="hideColumn"></ItemStyle>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="S.No." HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px" HeaderStyle-CssClass="hideColumn" ItemStyle-CssClass="hideColumn">
                    <ItemTemplate>
                        <asp:Label ID="lblModelId" runat="server" Text='<%# Bind("id") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                    <ItemStyle CssClass="hideColumn"></ItemStyle>
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="Service Type" HeaderStyle-HorizontalAlign="Left"  Visible="false"
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblServiceType" runat="server" Text='<%# Bind("ServiceType") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
           
                  <asp:TemplateField HeaderText="Service Code" HeaderStyle-HorizontalAlign="Left"  
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblServiceCode" runat="server" Text='<%# Bind("ServiceCode") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
               
                    <asp:TemplateField HeaderText="Service Name" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblServiceName" runat="server" Text='<%# Bind("ServiceName") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
               
                    <asp:TemplateField HeaderText="Price" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblPrice" runat="server" Text='<%# Bind("Price") %>'></asp:Label>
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
                </div>
            </div>
         </div>    </div>
                                 
</asp:Content>

