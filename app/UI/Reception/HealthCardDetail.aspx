<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="HealthCardDetail.aspx.cs" Inherits="UI_Reception_HealthCardDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Patient Health Card  Detail
        </h2>
                             <hr />
                             
         <div class="row">
               <div class="col-md-6">
         <b>  Search By Mobile Number</b>
         <asp:TextBox ID="txtmobile" runat="server"  CssClass="form-control">
           </asp:TextBox>
         </div>
               <div class="col-md-2">
                   <b>&nbsp;<br /></b>
               <asp:Button ID="btnsearch" runat="server" Text="Search" CssClass="btn-success" ToolTip="View Details" onclick="btnsearch_Click"  />
               </div>
          </div>
<div class="row">
    <div class="col-md-12">&nbsp;</div>
</div>       


    <div>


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
            
                
                
               
             <asp:TemplateField HeaderText="Patient Name" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                       <a   href="HealthCardPrint.aspx?rstid=<%#Eval("PatientMobile") %>">
                        <asp:Label ID="lblUserName" runat="server" Text='<%# Bind("PatientName") %>'></asp:Label>
                        </a>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
            
                 
                <asp:TemplateField HeaderText="Mobile No." HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblSponsorid" runat="server" Text='<%# Bind("PatientMobile") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                     <asp:TemplateField HeaderText="Card Number" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblCardNumber" runat="server" Text='<%# Bind("HealthCode") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                     <asp:TemplateField HeaderText="Address" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblAddress" runat="server" Text='<%# Bind("PatientAddress") %>'></asp:Label>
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
    
</asp:Content>

