<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="OpdPatientDetail.aspx.cs" Inherits="UI_Reception_OpdPatientDetail" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
            OPD Patient Details
        </h2>
           <hr />

                             <div id="print" runat="server">
    
                                              

   <asp:ImageButton ID="ImgBtnPrint" runat="server" Height="30px" CssClass="ExportBtn65" ImageUrl="../../assets/img/icon/print_icon.gif" Width="30px" onclick="ImgBtnPrint_Click" />
            &nbsp;&nbsp;
         <asp:ImageButton ID="ImgBtnExcel" runat="server" Height="30px" ImageUrl="../../assets/img/icon/excel_icon.gif" Width="30px" onclick="ImgBtnExcel_Click" />
            <br />
  <cc1:exportpanel id="ExportPanel1" runat="server"  BorderWidth="1px"
					BorderStyle="Dotted">
        <asp:Panel ID="Panel2" runat="server" Width="100%" >
              
    
<div>
           
            <div style="border: thin solid #000000; height:165px">                
   <%--<asp:Image ID="Image1" runat="server"  Width="100%"  />--%>&nbsp;
                <br />
                  <br />
                  <br />
                  <br />
                  <br />
                  <br />
                  <br />
                  <br />
                  <br />
                 <br />
                  <br />
                 <br />
                  <br />
                <br />
                  <br />
                 <br />
                  <br />
               
            </div>
           <p>&nbsp;&nbsp;</p>
  
<table width="100%"  style="display:table;visibility:visible;padding-bottom: 10px; height: 25px;">

  <tr>
       <td width="10%"><asp:Label ID="Label3" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label></td>
       <td width="53%"><b>&nbsp;&nbsp;&nbsp;&nbsp; <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label69" runat="server" >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label></td>
       <td width="12%"><b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
       <td width="2%"><asp:Label ID="Label15"  runat="server">&nbsp;&nbsp;&nbsp;</asp:Label></td>
       <td width="10%"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>
       
 </tr>
    </table>
    <table  width="100%"  style="height:25px">
  <tr>
     
       <td width="10%"><asp:Label ID="Label11"  runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label></td>
       <td width="40%"><b>&nbsp;&nbsp;<asp:Label ID="lblAddress" runat="server"></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label4"  runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label></td>
       <td width="20%"><b>&nbsp;&nbsp; <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
      <td width="2%"><asp:Label ID="label101" runat="server">&nbsp;&nbsp;</asp:Label></td>
       <td width="10%"><b>&nbsp;&nbsp;<asp:Label runat="server" ID="weihjtlbl"></asp:Label></b></td>
      
 </tr>
 </table>
    <table width="100%" style="margin-top:20px">
        <tr width="100%">
            <td width="35%">&nbsp;&nbsp;</td>
            <td width="65%">
                              <table style="width:100%;height:55px;padding:5px" >
  <tr style="width:100%">
      <td width="25%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No"></asp:Label></td>
       <td width="25%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
       <td width="15%"><asp:Label ID="Label48"  runat="server" Text="OPD NO"></asp:Label></td>
       <td width="35%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
 </tr>
         <tr style="width:100%">
    <td width="25%"><asp:Label ID="Label12" runat="server" Text="Doctor Name"></asp:Label></td>
    <td width="25%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="15%"><asp:Label ID="Label14"  runat="server" Text="Department"></asp:Label></td>
    <td width="35%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td> 
             </tr>
    </table>
            </td>
        </tr>
    </table>
   
                    <table style="width:100%">
                    <tr>
                        <td style="width:35%;">
                            
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                           
                           <table>
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>
                               <tr>
                                    <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>
                               <tr>
                                   <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                           
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>
                               <tr>
                                    <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>

                           
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>
                               <tr>
                                    <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                               </tr>

                           </table>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                            <p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
                        </td>
                        <td style="width:65%">
            
                        </td>
                        
                    </tr>
                </table>
               <table>
                   <tr>
                     <td>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         </td>
                   </tr>
               </table></div> 
             
      
  

    </asp:Panel>
               </cc1:exportpanel>
  &nbsp;</div>
</div>
                    </div>
                </div>
            </div>
         </div>
</asp:Content>

