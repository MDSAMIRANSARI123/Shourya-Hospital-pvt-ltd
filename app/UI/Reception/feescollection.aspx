<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="feescollection.aspx.cs" Inherits="UI_Reception_feescollection" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Patient Admission Form
        </h2>
    
                             <hr />
                             <br />
        <div class="row">
             <div class="col-md-4">
                 <b>Mobile No / OPD No</b>
                 <asp:Label runat="server" ID="datetimelbl" CssClass="form-control"></asp:Label>
             </div>
             <div class="col-md-2">
                 <b><br /></b>
                 <asp:Button ID="Button1" runat="server" Text="Search" CssClass="btn btn-success" />
             </div>
            <div class="col-md-4">
                 <b>Date & Time</b>
                 <asp:Label runat="server" ID="dateandtimelbl" CssClass="form-control"></asp:Label>
             </div>

        </div>
        <hr />
          <div class="row">
              <div class="col-md-4">
                  <b>Patient Name</b>
                  <asp:Label runat="server" ID="pnamelbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                  <b>OPD Time</b>
                    <asp:Label runat="server" ID="Label1" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                    <b>Mobile No</b>
                    <asp:Label runat="server" ID="Label2" CssClass="form-control"></asp:Label>
              </div>
        </div>
                             <div class="row">
                                 <div class="col-md-12">&nbsp;</div>
                             </div>
        <div class="row">
              <div class="col-md-4">
                     <b>Gender</b>
                    <asp:Label runat="server" ID="genderlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                     <b>Age</b>
                    <asp:Label runat="server" ID="agelbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                     <b>AadharNo</b>
                    <asp:Label runat="server" ID="aadharnolbl" CssClass="form-control"></asp:Label>
              </div>
        </div>
                             <div class="row">
                                 <div class="col-md-12">&nbsp;</div>
                             </div>
        <div class="row">
              <div class="col-md-4">
                  <b>Department</b>
                  <asp:Label runat="server" ID="departmentlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                   <b>Consultant Doctor</b>
                  <asp:Label runat="server" ID="doctorlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4"></div>
        </div>
        <hr />
      
                             <div class="row">
                                  <div class="col-md-4">
                                      <b>Service Name</b>
                                      <asp:DropDownList runat="server" ID="serviceddl" CssClass="form-control"></asp:DropDownList>
                                  </div>
                                  <div class="col-md-2">
                                      <b>Rate</b>
                                      <asp:Label runat="server" ID="ratelbl" CssClass="form-control"></asp:Label>
                                  </div>
                                   <div class="col-md-2">
                                      <b>Quantity</b>
                                      <asp:TextBox runat="server" ID="quantitytxt" CssClass="form-control"></asp:TextBox>
                                  </div>
                                  <div class="col-md-2">
                                      <b>Total Amount</b>
                                      <asp:Label runat="server" ID="amountlbl" CssClass="form-control"></asp:Label>
                                  </div>
                                 <div class="col-md-2">
                                      <b><br /></b>
                                      <asp:Button runat="server" ID="addbtn" Text="Add" CssClass="btn btn-success" />
                                  </div>
                             </div>
        </div>
                    </div>
                </div>
            </div>
         </div>
</asp:Content>

