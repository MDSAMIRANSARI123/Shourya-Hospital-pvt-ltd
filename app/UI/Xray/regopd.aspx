<%@ Page Title="" Language="C#" MasterPageFile="~/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="regopd.aspx.cs" Inherits="UI_Reception_regopd" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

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
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
           Patient Registration
        </h2>
  
        <div class="row">
             <div class="col-md-4">
                 <b>Date and Time</b>
                 <asp:Label runat="server" ID="datetimelbl" CssClass="form-control"></asp:Label>
             </div>
             <div class="col-md-4">
                 <b>Registration Date</b>
                 <asp:TextBox runat="server"  ID="regdatetxt" CssClass="form-control"></asp:TextBox>
                  <asp:CalendarExtender ID="regdatetxt_CalendarExtender" runat="server" 
                                        Enabled="True" Format="dd/MM/yyyy" TargetControlID="regdatetxt">
                                    </asp:CalendarExtender>
                                     <br />
                                      <span class="color">[ DD/MM/YYYY ]</span> <br />
                                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" 
                                            runat="server" 
                                            ValidationExpression="^(((((0[1-9])|(1\d)|(2[0-8]))\/((0[1-9])|(1[0-2])))|((31\/((0[13578])|(1[02])))|((29|30)\/((0[1,3-9])|(1[0-2])))))\/((20[0-9][0-9])|(19[0-9][0-9])))|((29\/02\/(19|20)(([02468][048])|([13579][26]))))$ "
                                             ControlToValidate="regdatetxt" ValidationGroup="save"
                 ErrorMessage="Invalid Date Format" SetFocusOnError="True"> </asp:RegularExpressionValidator>
             </div>
             <div class="col-md-4">
                 <b>No. of Visit</b>
                 <asp:TextBox runat="server" ID="visittxt" CssClass="form-control"    onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" 
        Value="1"   ></asp:TextBox>
             </div>
         </div>
       
        <div class="row">    
             <div class="col-md-12">&nbsp;</div>
         </div>

         <div class="row">
             <div class="col-md-4">
                 <b>Patient Name <span style="color:red">*</span></b>
                 <asp:TextBox runat="server" ID="nametxt" CssClass="form-control" required="*"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b>Age <span style="color:red">*</span></b>
                 <asp:TextBox runat="server" ID="agetxt" CssClass="form-control" required="*"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b>Gender <span style="color:red">*</span></b>
                  <asp:DropDownList runat="server" ID="genderddl" CssClass="form-control">
                      <asp:ListItem>Select Gender</asp:ListItem>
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
                  <b>Department <span style="color:red">*</span></b>
                 <asp:DropDownList runat="server" ID="departmentddl" CssClass="form-control" 
                      AutoPostBack="true" onselectedindexchanged="departmentddl_SelectedIndexChanged"></asp:DropDownList>
             </div>
              <div class="col-md-4">
                   <b>Select Doctor <span style="color:red">*</span></b>
                   <asp:DropDownList runat="server" ID="doctorddl" CssClass="form-control"></asp:DropDownList>
             </div>
         </div>
         <div class="row">
            <div class="col-md-12">&nbsp;</div>
        </div>
        
       
         <div class="row">
             
             <div class="col-md-4">
                   <b>Address</b>
                 <asp:TextBox runat="server" ID="addresstxt" CssClass="form-control"></asp:TextBox>
             </div>
              <div class="col-md-4">
                   <b>Patient Aadhar Card Number</b>
                 <asp:TextBox runat="server" ID="paadharcardnotxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-4">
                   <b><br /></b>
                <asp:Button runat="server" ID="submitbtn" Text="Submit" CssClass="btn btn-success" 
                       onclick="submitbtn_Click" />
             </div>

         </div>
                             <hr />
                             <div class="row">
                                 <div class="col-md-8">&nbsp;</div>
                                   <div class="col-md-2">
                                      <asp:Button runat="server" ID="prescrriptionbtn" CssClass="btn-success" Text="Print Prescription" />
                                   </div>
                                   <div class="col-md-2">
                                          <asp:Button runat="server" ID="Button1" CssClass="btn-success" Text="Print Bill" />
                                   </div>
                             </div>
     </div>
                           
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

