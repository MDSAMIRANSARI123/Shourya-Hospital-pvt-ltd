<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="IPDPatientDetail.aspx.cs" Inherits="UI_Reception_IPDPatientDetail" %>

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
             Patient Addmission Form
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
            <h1 style="text-align:center"> Patient Admission </h1></div>


            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/headeropd.png" Width="100%" Height="132px" />
               
            </div>
            <div>

<table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 10px; height: 100px;">
 <tr>
        <td width="20%"><asp:Label ID="Label48"  runat="server" Text ="IPD No."></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label4"  runat="server" Text ="IPD Date"></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
     </tr>
    <tr>
        <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="OPD No." ></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblopd"  runat="server" ></asp:Label></b></td>
         <td width="20%" ><asp:Label ID="Label3"  runat="server" Text="Patient Name" ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
        </tr>
    <tr>
        <td width="20%"><asp:Label ID="Label1"  runat="server" Text="Blood Group" ></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblbgroup" runat="server" ></asp:Label> </b></td>
        <td width="20%" class="auto-style1"><asp:Label ID="Label15"  runat="server" Text="Gender" ></asp:Label></td>
        <td width="30%" class="auto-style1"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>
    </tr>
   <tr>
       <td width="20%" class="auto-style1"><asp:Label ID="Label5"  runat="server" Text="Weight" ></asp:Label></td>
       <td width="30%" class="auto-style1"><b> <asp:Label ID="lblWeight" runat="server" ></asp:Label> </b></td>

      

        <td width="20%"><asp:Label ID="Label6"  runat="server" Text="Allergy" ></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblallergy" runat="server" ></asp:Label> </b></td>
 </tr>
    <tr>
         <td width="20%" ><asp:Label ID="Label2"  runat="server" Text="Nationality" ></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lblNationality"  runat="server" ></asp:Label></b></td>
   
         <td width="20%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No."></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>     
   </tr>


<tr>
       <td width="20%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address "></asp:Label></td>
       <td width="30%"><b><asp:Label ID="addresslbl" runat="server"></asp:Label></b></td>
      
</tr>


<tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="Doctor Name"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="20%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="30%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>
</tr>
</table>
</div>         
            
       
 
  
    <div>
        <table style="width:100%">
            <tr style="width:100%">
                <td style="width:50%">Remarks : <asp:Label runat="server" ID="remarkslbl"></asp:Label></td>
                <td style="width:48%">Added By : <asp:Label runat="server" ID="addedbylbl"></asp:Label></td>
            </tr>
        </table>
        <table width="100%"   style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
    
</div>
            <div>
</div> 
              

    </asp:Panel>
               </cc1:exportpanel>
  &nbsp;</div>
     
              

    </asp:Panel>
               </cc1:exportpanel>
  &nbsp;</div>
</div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

