<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="patientadmissionform.aspx.cs" Inherits="UI_Reception_patientadmissionform" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style1 {
            height: 20px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-10 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
             <div>     
        <h2>
           Patient Admission Form
        </h2>
                             <hr />
   
        <div class="row">
             <div class="col-md-4">
                 <b> OPD No</b>
                 <asp:TextBox runat="server" ID="opdnotxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-2">
                 <b><br /></b>
                 <asp:Button runat="server" Text="Search" CssClass="btn btn-success" 
                     id="btnsearch" onclick="btnsearch_Click"
                    />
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
                  <b>Address</b>
                    <asp:Label runat="server" ID="lblAddress" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                    <b>Mobile No</b>
                    <asp:Label runat="server" ID="lblmobile" CssClass="form-control"></asp:Label>
              </div>
        </div>
                             <div class="col-md-12">&nbsp;</div>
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
                     <b>Aadhar No</b>
                    <asp:Label runat="server" ID="aadharnolbl" CssClass="form-control"></asp:Label>
              </div>
        </div>
                              <div class="col-md-12">&nbsp;</div>
        <div class="row">
              <div class="col-md-4">
                  <b>Department</b>
                  <asp:Label runat="server" ID="departmentlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                   <b>Consultant Doctor</b>
                  <asp:Label runat="server" ID="doctorlbl" CssClass="form-control"></asp:Label>
              </div>
             
            
        </div>
        <div class="row">
            <div class="col-md-4">
                <b>Blood Group</b>
                <asp:TextBox runat="server" ID="bloodbrouptxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4">
                 <b>Allergy</b>
                <asp:TextBox runat="server" ID="allergytxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4">
                 <b>Religion</b>
                <asp:TextBox runat="server" ID="religiontxt" CssClass="form-control"></asp:TextBox>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4">
                <b>Nationality</b>
                <asp:TextBox runat="server" ID="nationalitytxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4">
                 <b>Weight</b>
                <asp:TextBox runat="server" ID="txtWeight" CssClass="form-control"></asp:TextBox>
            </div>
           <div class="col-md-4" style="padding:10px">
                 <b>Room No</b>
                 <asp:DropDownList runat="server" ID="roomnoddl" CssClass="form-control"></asp:DropDownList>
                      </div>
        </div>
<div class="row">

    <div class="row">

                             <div class="col-md-8">&nbsp;</div>


                               <div class="col-md-2">
                  <br />
              <asp:Button ID="btnsave" CssClass="btn btn-success" runat="server" Text="Save" onclick="btnsave_Click" />
                
              </div>



                              <div class="col-md-2"><br />
                <asp:Button runat="server" ID="btnprint" Text="Print" 
                 CssClass="btn btn-success" onclick="btnprint_Click" />
            </div>
        </div>

    </div>

                 


                 </div>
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
   
         <td width="20%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No."></asp:Label> </td>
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
    <tr>
          <td width="20%"><asp:Label ID="Label7" runat="server" Text="Room Number"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lblroomnum" runat="server"></asp:Label></b></td>
    <td width="20%">&nbsp;</td>
    <td width="30%"><b> &nbsp;</b></td>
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
        </div>


                             </div>
                    </div>
                </div>
            </div>
        
    

</asp:Content>

