<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Admin/admin.master" AutoEventWireup="true" CodeFile="mfrmpathology.aspx.cs" Inherits="app_UI_Admin_mfrmpathology" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Pathology
        </h2>
           <hr />
                             <div class="row">
                                 <div class="col-md-6">
                                     <div class="row">
                                         <div class="col-md-12">
                                             <b>Name</b><br />
                <asp:TextBox runat="server" ID="txtName" CssClass="form-control"></asp:TextBox>
                                     <hr />
                                         </div>
                                         <div class="col-md-12">
                                                <b>Description</b>
                <asp:TextBox runat="server" ID="txtDescription" CssClass="form-control"></asp:TextBox>
                <hr />
                                         </div>
                                         <div class="col-md-12">
                                             <b>Amount</b>
                <asp:TextBox runat="server" ID="txtAmount" CssClass="form-control" placeholder="0.00"></asp:TextBox>
                <hr />
                                         </div>
                                           <div class="col-md-2"><asp:Button ID="btnsave" runat="server" Text="Save" CssClass="btn-success" OnClick="btnsave_Click"/></div>
                  <div class="col-md-2"> <asp:Button ID="btnupdate" runat="server" Text="Update" CssClass="btn-success" OnClick="btnupdate_Click" /></div>
                                     </div>
                                   
             
         
                                 </div>
                                
                                 
                                
           
                                 

                
             


                                 <div class="col-md-6">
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

                 <asp:TemplateField HeaderText="Delete" HeaderStyle-HorizontalAlign="Left" 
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

              
                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="60px" HeaderStyle-CssClass="hideColumn" ItemStyle-CssClass="hideColumn">
                    <ItemTemplate>
                        <asp:Label ID="lblModelId" runat="server" Text='<%# Bind("id") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                    <ItemStyle CssClass="hideColumn"></ItemStyle>
                </asp:TemplateField>
                
                  <asp:TemplateField HeaderText="Name" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblName" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
               
                    <asp:TemplateField HeaderText="Description" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblDescription" runat="server" Text='<%# Bind("Description") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 

                 <asp:TemplateField HeaderText="Amount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblAmount" runat="server" Text='<%# Bind("Amount") %>'></asp:Label>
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
    </div>
        </div>
</asp:Content>

