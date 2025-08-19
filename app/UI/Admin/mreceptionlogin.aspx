<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="mreceptionlogin.aspx.cs" Inherits="UI_Admin_mreceptionlogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
             Reception Login
        </h2>
           <hr />
                <div class="row">
                <div class="col-md-4">
                <b>Name</b>
                <asp:TextBox runat="server" ID="nametxt" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-md-4">
                <b>Mobile No</b>
                <asp:TextBox runat="server" ID="mobileno" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-md-4">
                <b>Email Id</b>
                <asp:TextBox runat="server" ID="emailidtxt" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-md-4">
                <b>Designation</b>
                <asp:TextBox runat="server" ID="designationtxt" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="col-md-4">
                <b>Pan No</b>
                <asp:TextBox runat="server" ID="pannotxt" CssClass="form-control"></asp:TextBox>
                </div>
                 <div class="col-md-4">
                <b>Aadhar No</b>
                <asp:TextBox runat="server" ID="aadharnotxt" CssClass="form-control"></asp:TextBox>
                </div>
                 <div class="col-md-4">
                <b>Address</b>
                <asp:TextBox runat="server" ID="addresstxt" CssClass="form-control"></asp:TextBox>
                </div>
          <div class="col-md-2">
              <b><br /></b>
            <asp:Button ID="btnsave" runat="server" Text="Save" CssClass="btn-success" onclick="btnsave_Click" />
          </div>

        <div class="col-md-2">
             <b><br /></b>
            <asp:Button ID="btnupdate" runat="server" Text="Update" CssClass="btn-success" onclick="btnupdate_Click" />
       </div>
              
            </div>
         <hr />
                             <div class="row">
                                
                                         <div class="col-md-12">
                                              <asp:Panel ID="Panel1" runat="server" ScrollBars="Auto" Width="90%" style="padding:20px">  
                                        <asp:GridView ID="gvList" runat="server"></asp:GridView>
                                              </asp:Panel>
                                         </div>
                                 </div>
                             </div>
                    </div>
                </div>
            </div>
         </div>
    
</asp:Content>

