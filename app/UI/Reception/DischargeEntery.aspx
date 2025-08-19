<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="DischargeEntery.aspx.cs" Inherits="UI_Reception_DischargeEntery" %>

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
           Patient Discharge Form
        </h2>
   <hr />
                             <div id="pdformdiv" runat="server" >
        <div class="row">
              <div class="col-md-4" style="padding:10px">
                 <b> Discharge Date </b>
               <asp:TextBox ID="txtpurdate" runat="server"  CssClass="form-control" ></asp:TextBox>
    <asp:CalendarExtender ID="txtpurdate_CalendarExtender" runat="server" 
                                        Enabled="True" Format="dd/MM/yyyy" TargetControlID="txtpurdate">
                                    </asp:CalendarExtender>
                                     <br />
                                      <span class="color">[ DD/MM/YYYY ]</span> <br />
                                       <asp:RegularExpressionValidator ID="RegularExpressionValidator4" 
                                            runat="server" 
                                            ValidationExpression="^(((((0[1-9])|(1\d)|(2[0-8]))\/((0[1-9])|(1[0-2])))|((31\/((0[13578])|(1[02])))|((29|30)\/((0[1,3-9])|(1[0-2])))))\/((20[0-9][0-9])|(19[0-9][0-9])))|((29\/02\/(19|20)(([02468][048])|([13579][26]))))$ "
                                             ControlToValidate="txtpurdate" ValidationGroup="save"
                 ErrorMessage="Invalid Date Format" SetFocusOnError="True"> </asp:RegularExpressionValidator>

             </div>
             <div class="col-md-4" style="padding:10px">
                 <b> IPD No</b>
                 <asp:TextBox runat="server" ID="opdnotxt" CssClass="form-control"></asp:TextBox>
             </div>
             <div class="col-md-2" style="padding:10px">
                 <b><br /></b>
                 <asp:Button runat="server" Text="Search" CssClass="btn btn-success" 
                     id="btnsearch" onclick="btnsearch_Click"
                    />
             </div>
            <div class="col-md-4" style="padding:10px">
                 <b>Date & Time</b>
                 <asp:Label runat="server" ID="dateandtimelbl" CssClass="form-control"></asp:Label>
             </div>

        </div>
        <hr />
        <div class="row">
              <div class="col-md-4" style="padding:10px">
                  <b>Patient Name</b>
                  <asp:Label runat="server" ID="pnamelbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4" style="padding:10px">
                  <b>Address</b>
                    <asp:Label runat="server" ID="lblAddress" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4" style="padding:10px">
                    <b>Mobile No</b>
                    <asp:Label runat="server" ID="lblmobile" CssClass="form-control"></asp:Label>
              </div>
        </div>

        <div class="row">
              <div class="col-md-4" style="padding:10px">
                     <b>Gender</b>
                    <asp:Label runat="server" ID="genderlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4" style="padding:10px">
                     <b>Age</b>
                    <asp:Label runat="server" ID="agelbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4" style="padding:10px">
                     <b>Aadhar No</b>
                    <asp:Label runat="server" ID="aadharnolbl" CssClass="form-control"></asp:Label>
              </div>
        </div>
                              
        <div class="row">
              <div class="col-md-4" style="padding:10px">
                  <b>Department</b>
                  <asp:Label runat="server" ID="departmentlbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4" style="padding:10px">
                   <b>Consultant Doctor</b>
                  <asp:Label runat="server" ID="doctorlbl" CssClass="form-control"></asp:Label>
              </div>
             
            
        </div>
        <div class="row">
            <div class="col-md-4" style="padding:10px">
                <b>Blood Group</b>
                <asp:TextBox runat="server" ID="bloodbrouptxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4" style="padding:10px">
                 <b>Allergy</b>
                <asp:TextBox runat="server" ID="allergytxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4" style="padding:10px">
                 <b>Religion</b>
                <asp:TextBox runat="server" ID="religiontxt" CssClass="form-control"></asp:TextBox>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4" style="padding:10px">
                <b>Nationality</b>
                <asp:TextBox runat="server" ID="nationalitytxt" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4" style="padding:10px">
                 <b>Weight</b>
                <asp:TextBox runat="server" ID="txtWeight" CssClass="form-control"></asp:TextBox>
            </div>
            <div class="col-md-4" style="padding:10px">
                  <b>Room No</b>
                  <asp:Label runat="server" ID="roomnolbl" CssClass="form-control"></asp:Label>
                      </div>
            </div>
                     <div class="row">
            <div class="col-md-4" >
                  <b>Diagnosis </b>
                  <asp:TextBox runat="server" ID="txtDiagnosis" CssClass="form-control" TextMode="MultiLine" Height="150"></asp:TextBox>
                      </div>
             <div class="col-md-4" style="padding:10px">
                  <b>History </b>
                  <asp:TextBox runat="server" ID="txtHistory" CssClass="form-control" TextMode="MultiLine" Height="150"></asp:TextBox>
                      </div>
             <div class="col-md-4" style="padding:10px">
                  <b>Investigation</b>
                  <asp:TextBox runat="server" ID="txtInvestigation" CssClass="form-control" TextMode="MultiLine" Height="150"></asp:TextBox>
                      </div>
                                     </div>
                                 
           <div class="row">
             <div class="col-md-4" style="padding:10px">
                  <b>Drug</b>
                  <asp:TextBox runat="server" ID="txtDrug" CssClass="form-control" TextMode="MultiLine" Height="150"></asp:TextBox>
                      </div>
             <div class="col-md-4" style="padding:10px">
                  <b>Advise</b>
                 <asp:TextBox runat="server" ID="txtAdvise" CssClass="form-control" TextMode="MultiLine" Height="150"></asp:TextBox>
                      </div>
               </div>
               
        </div>
         <div class="row">
             <div class="col-md-8">
                 &nbsp;
             </div>
              <div class="col-md-2">
                  <br />
              <asp:Button ID="btnsave" CssClass="btn btn-success" runat="server" Text="Save" onclick="btnsave_Click" />
                
              </div>
              <div class="col-md-2"><br />
                <asp:Button runat="server" ID="btnprint" Text="Print" 
                 CssClass="btn btn-success" onclick="btnprint_Click" />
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
              
<div><h2 style="text-align:center"> Discharge Slip </h2></div>


            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/headeropd.png" Width="100%" Height="152px" />
               
            </div>
           <div>

<table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 10px; height: 100px;">
 <tr>
       <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="Discharge No. :-" ></asp:Label>:-</td>
       <td width="30%"><b> <asp:Label ID="lbldischarge"  runat="server" ></asp:Label></b></td>

        <td width="20%"><asp:Label ID="Label1"  runat="server" Text="Blood Group" ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblbgroup" runat="server" ></asp:Label> </b></td>
 </tr>
   <tr>
       <td width="20%" ><asp:Label ID="Label2"  runat="server" Text="Nationality. :-" ></asp:Label>:-</td>
       <td width="30%"><b> <asp:Label ID="lblNationality"  runat="server" ></asp:Label></b></td>

        <td width="20%"><asp:Label ID="Label6"  runat="server" Text="Allergy" ></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblallergy" runat="server" ></asp:Label> </b></td>
 </tr>

    
    <tr>
      
       <td width="20%" class="auto-style1"><asp:Label ID="Label15"  runat="server" Text="Gender" ></asp:Label></td>
       <td width="30%" class="auto-style1"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>
         <td width="20%" class="auto-style1"><asp:Label ID="Label5"  runat="server" Text="Weight" ></asp:Label></td>
       <td width="30%" class="auto-style1"><b> <asp:Label ID="lblWeight" runat="server" ></asp:Label> </b></td>

 </tr>
<%--  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>
  <tr>
       <td width="20%" ><asp:Label ID="Label3"  runat="server" Text="PatientName" ></asp:Label>:-</td>
       <td width="30%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label4"  runat="server" Text ="Ipd Date"></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
 </tr>
<%-- <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>
 <tr>
         <td width="20%"><asp:Label ID="Label67"  runat="server" Text ="MobileNo"></asp:Label> :-</td>
         <td width="30%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
         <td width="20%"><asp:Label ID="Label48"  runat="server" Text ="IPd No"></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
         <td width="30%"></td>
  </tr>
<%--     <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>
  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"><asp:Label ID="Label7"  runat="server" Text ="Discharge Date"></asp:Label></td>
        <td width="30%"><asp:Label ID="lblDischargeDate"  runat="server"></asp:Label></td>
        <td width="30%"></td>
 </tr>

<tr>
       <td width="20%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="addresslbl" runat="server"></asp:Label></b></td>
       <td width="30%"></td>
</tr>
<%--<tr>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="30%"></td>
</tr>--%>

<tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="DoctorName:"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="20%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="30%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>
    <td width="30%"></td>
</tr>
</table>
</div>         
            

           <div>
 <table>
                    <tr>
                  
                        <td style="width:100%;background-image:url(../../assets/img/healthcardmid.jpg)">
                            <p><b>Diagnosis : -</b><asp:Label ID="lblDiagnosis" runat="server"></asp:Label></p>
                            <br /><br /><br /><br /><br />

                            <p><b>History :-</b>
                                <asp:Label ID="lblHistory" runat="server"></asp:Label>
                            </p>
                              <br /><br /><br /><br /><br />
                            <p><b>Investigation :-</b><asp:Label ID="lblInvestigation" runat="server"></asp:Label></p>
                           <br /><br /><br /><br /><br />
                              <p>Drugs Used :- <asp:Label ID="lblDrugs" runat="server"></asp:Label></p>
                              <br /><br /><br /><br /><br />
                            <p>Advised :- <asp:Label ID="lblAdvise" runat="server"></asp:Label></p>
                              <br /><br /><br /><br /><br />
                          
                             <br /><br /><br /><br /><br />
                               </td>
                    </tr>
                </table>

                <table width="100%" style="margin-bottom:20px"
                    <tr width="100%">
                  
                     <td style="width:90%">
                        <p style="text-align:right"> <b> (Signature RMO) &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</b></p>
                     </td>
                   
                        </tr>
                </table>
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

