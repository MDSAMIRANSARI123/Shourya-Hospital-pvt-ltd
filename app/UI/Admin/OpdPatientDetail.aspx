<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Admin/admin.master" AutoEventWireup="true" CodeFile="OpdPatientDetail.aspx.cs" Inherits="UI_Reception_OpdPatientDetail" %>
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
           
            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/icon/prescriptioheader.png" Width="100%" Height="152px" />
               
            </div>
            <div><table width="100%" border="1" style="display:table;visibility:visible;padding-bottom: 10px; height: 60px;">
 <tr>
       <td width="10%"><asp:Label ID="Label4"  runat="server" Text ="OPD Date"></asp:Label></td>
       <td width="25%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label48"  runat="server" Text ="OPD No."></asp:Label></td>
       <td width="5%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>     
      
       <td width="10%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No"></asp:Label></td>
       <td width="15%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>  
          <td width="10%"></td>
           <td width="15%"></td>
  </tr>
  <tr>
       <td width="10%"><asp:Label ID="Label3" runat="server" Text="Patient Name" ></asp:Label></td>
       <td width="25%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
       <td width="5%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label15"  runat="server" Text="Gender" ></asp:Label></td>
       <td width="15%"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>
       <td width="10%"><asp:Label ID="label101" runat="server" Text="Weight"></asp:Label></td>
       <td width="15%"><b><asp:Label runat="server" ID="weihjtlbl"></asp:Label></b></td>
 </tr>
    </table>
    <table  width="100%" border="1" style="height:30px">
  <tr>
       <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="Aadhar No" ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lbladhar"  runat="server" ></asp:Label></b></td>
       
       <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblAddress" runat="server"></asp:Label></b></td>
 </tr>
 </table>
    <table style="width:100%;height:30px" border="1">
  <tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="Doctor Name"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="20%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="30%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>  

 </tr>
    </table>
               <table style="width:100%">
                    <tr>
                        <td style="width:35%;border-color:#988f8f;border-right:solid">
                            
                            <p>Inv.</p>
                            <p>CBC</p>
                            <p>RFT</p>
                            <p>LFT</p>
                            <p>RBS</p>
                            <p>T3,T4,Tsh</p>
                            <p>S.electrolite</p>
                            <p>S.Amylase</p>
                            <p>S.Lipase</p>
                            <p>HIV</p>
                            <p>HBsAG</p>
                            <p>HCV</p>
                            <p>ABO</p>
                            <p>RH</p>
                            <p>Urine</p>
                            <p>Urine C/s</p>
                            <p>BT.CT</p>
                            <p>Blood........P.P.</p>
                            <p>........Fasting</p>
                           <table>
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>Whole Abd</td>
                               </tr>
                               <tr>
                                    <td>usg</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>Upper Abd</td>
                               </tr>
                               <tr>
                                   <td>X-ray</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                           
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>PA View</td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>AP View</td>
                               </tr>
                               <tr>
                                    <td>Chest</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>

                           
                               <tr>
                                   <td></td> <td>&nbsp;&nbsp;</td> <td>ERECT</td>
                               </tr>
                               <tr>
                                    <td>Abd</td> <td>&nbsp;&nbsp;</td> <td></td>
                               </tr>
                               <tr>
                                    <td></td> <td>&nbsp;&nbsp;</td> <td>SUPINE</td>
                               </tr>

                           </table>
                            <p>KUB</p>
                            <p>LUMBER</p>
                            <p>IVP</p>
                            <p>CT</p>
                            <p>MRI</p>
                        </td>
                        <td style="width:65%">
                            <img src="../../assets/img/healthcardmid.jpg" />
                        </td>
                        
                    </tr>
                </table>
               <table>
                   <tr>
                     <td>
                         <img src="../../assets/img/footer.png" class="img-responsive" />
                         </td>
                   </tr>
               </table>
</div> 
             
 
          
         
 
     
              

    </asp:Panel>
               </cc1:exportpanel>
  &nbsp;</div>
</div>
                    </div>
                </div>
            </div>
         </div>
</asp:Content>

