<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="AddHealthCard.aspx.cs" Inherits="UI_Reception_AddHealthCard" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>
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
           Patient Health Card  Admission Form
        </h2>
                             <hr />
   
        <div class="row">
             <div class="col-md-6">
                 <b>Patient Name &nbsp; <asp:RequiredFieldValidator runat="server" ID="pnamereq" ControlToValidate="nametxt" ErrorMessage="*" style="color:red"></asp:RequiredFieldValidator></b>
                 <asp:TextBox runat="server" ID="nametxt" CssClass="form-control" BorderColor="Black"></asp:TextBox>
            </div>
        
             <div class="col-md-6">
                 <b>Patient Mobile &nbsp; <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator1" ControlToValidate="mobiletxt" ErrorMessage="*" style="color:red"></asp:RequiredFieldValidator></b>
                 <asp:TextBox runat="server" ID="mobiletxt" CssClass="form-control" TextMode="Phone" BorderColor="Black"></asp:TextBox>
             </div>
        </div>
                             <div class="row">
                                 <div class="col-md-12">&nbsp;</div>
                             </div>

                              <div class="row">
      
              <div class="col-md-6">
                 <b>Patient Address &nbsp; <asp:RequiredFieldValidator runat="server" ID="RequiredFieldValidator2" ControlToValidate="txtAddress" ErrorMessage="*" style="color:red"></asp:RequiredFieldValidator></b>
                 <asp:TextBox runat="server" ID="txtAddress" CssClass="form-control" TextMode="MultiLine" BorderColor="Black"></asp:TextBox>
             </div>
                                    <div class="col-md-6">
                 <b>Discount(%)</b>
                 <asp:TextBox runat="server" ID="txtcommission" CssClass="form-control"     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right;border-color:black" ToolTip="Discount%" Value="0.00"></asp:TextBox>
             </div>
        
        </div>
        <hr />
       
            <div class="col-md-6"><br />
                <asp:Button runat="server" ID="btnsave" Text="Save" 
                 CssClass="btn btn-success" OnClick="btnsave_Click"  />
            </div>



                              <div class="col-md-6"><br />
                <asp:Button runat="server" ID="btnprint" Text="Print" 
                 CssClass="btn btn-success" onclick="btnprint_Click" />
            </div>
        <div id="print" runat="server">
         <div class="row">
              <div class="col-md-3">&nbsp;</div>
              <div class="col-md-6">
 <asp:ImageButton ID="ImgBtnPrint" runat="server" Height="30px" CssClass="ExportBtn65" ImageUrl="../../assets/img/icon/print_icon.gif" Width="30px" onclick="ImgBtnPrint_Click" />
            &nbsp;&nbsp;
         <asp:ImageButton ID="ImgBtnExcel" runat="server" Height="30px" ImageUrl="../../assets/img/icon/excel_icon.gif" Width="30px" onclick="ImgBtnExcel_Click" />
            <br />
  <cc1:exportpanel id="ExportPanel1" runat="server"  BorderWidth="1px"
					BorderStyle="Dotted">
        <asp:Panel ID="Panel2" runat="server" Width="100%" >
              
<div>
        
            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/jhhealthcard.png" Width="100%" Height="70px" />
              
            </div>
            <div style="background-image:url(../../assets/img/healthcardmid.jpg)">

                 <table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 1px;">
 
  

  <tr>
       <td width="25%"><asp:Label ID="Label48"  runat="server" Text ="Health Card No"></asp:Label></td>
       <td width="25%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
       <td width="25%"><asp:Label ID="Label4"  runat="server" Text ="Join Date"></asp:Label></td>
       <td width="25%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
 </tr>
                       </table>
                 <table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 1px;">
 
 <tr>
      <td width="25%" ><asp:Label ID="Label3"  runat="server" Text="PatientName" ></asp:Label>:-</td>
       <td width="75%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
        
  </tr>
                    <tr>
                         <td width="25%"><asp:Label ID="Label67"  runat="server" Text ="MobileNo"></asp:Label> :-</td>
         <td width="75%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
        
                    </tr>
  
                 </table>

                 <table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 1px;">
 
<tr>
     
       <td width="25%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
       <td width="75%"><b><asp:Label ID="addresslbl" runat="server"></asp:Label></b></td>
       
</tr>
                    </table>

                <table>
                    <tr>
                        <td>
                            <p><b>Highlights</b></p>
                        </td>
                       
                    </tr>
                    <tr>
                        <td><i>&nbsp;*&nbsp; 25% Off hospital services</i></td>
                    </tr>
                     <tr>
                        <td><i>&nbsp;*&nbsp; 15% Off Medicine</i></td>
                    </tr>
                     <tr>
                        <td><i>&nbsp;*&nbsp; 25% Off Diagnosis</i></td>
                    </tr>
                </table>

                </div>
              

    </asp:Panel>
               </cc1:exportpanel></div>
              <div class="col-md-3">&nbsp;</div>
         </div>
    
                                              

  &nbsp;</div>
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


