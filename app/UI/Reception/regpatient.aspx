<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="regpatient.aspx.cs" Inherits="UI_Reception_regpatient" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Patient Registration
        </h2>
    <div class="container">
        <div class="row">
             <div class="col-md-4">
                 <b>Date and Time</b>
                 <asp:Label runat="server" ID="datetimelbl" CssClass="form-control"></asp:Label>
             </div>
             <div class="col-md-4">
                 <b>Registration Date</b>
                 <asp:TextBox runat="server"  ID="regdatetxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-4">
                 <b></b>
             </div>
         </div>
         <div class="row">
             <div class="col-md-4">
                 <b>Name <span style="color:red">*</span></b>
                 <asp:TextBox runat="server" ID="nametxt" CssClass="form-control" required="*"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b>Age <span style="color:red">*</span></b>
                 <asp:TextBox runat="server" ID="agetxt" CssClass="form-control" required="*"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b>Gender <span style="color:red">*</span></b>
                  <asp:DropDownList runat="server" ID="genderddl" CssClass="form-control">
                      <asp:ListItem>Male</asp:ListItem>
                      <asp:ListItem>Female</asp:ListItem>
                  </asp:DropDownList>
             </div>

          </div>
        <div class="row">
            <div class="col-md-12">&nbsp;</div>
        </div>
         <div class="row">
             <div class="col-md-4">
                 <b>Mobile No.<span style="color:red">*</span></b>
                  <asp:TextBox runat="server" ID="mobilenotxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-4">
                 <b>Email Id</b>
                 <asp:TextBox runat="server" ID="emailidtxt" CssClass="form-control"></asp:TextBox>
             </div>
         </div>
         <div class="row">
            <div class="col-md-12">&nbsp;</div>
        </div>
         <div class="row">
             <div class="col-md-4">
                 <b>Problem <span style="color:red">*</span></b>
                 <asp:TextBox runat="server" ID="problemtxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-4">
                  <b>Department <span style="color:red">*</span></b>
                 <asp:DropDownList runat="server" ID="departmentddl" CssClass="form-control"></asp:DropDownList>
             </div>
             <div class="col-md-4">
                   <b>Select Doctor <span style="color:red">*</span></b>
                   <asp:DropDownList runat="server" ID="doctorddl" CssClass="form-control"></asp:DropDownList>
             </div>
         </div>
         <div class="row">
             
             <div class="col-md-4">
                  
             </div>
         </div>
         <div class="row">
             <div class="col-md-4">
                   <b>Available Slot</b>
                 <asp:DropDownList runat="server" ID="availableslotddl" CssClass="form-control"></asp:DropDownList>
             </div>
             <div class="col-md-4">
                   <b>GST Number</b>
                    <asp:TextBox runat="server" ID="gstnotxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b>Address</b>
                 <asp:TextBox runat="server" ID="addresstxt" CssClass="form-control"></asp:TextBox>
             </div>
         </div>
    </div>
                             </div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

