<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="IpdAdvanced.aspx.cs" Inherits="UI_Reception_IpdAdvanced" %>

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
           Patient Advanced Form
        </h2>
   <hr />
                             <div id="pdformdiv" runat="server" >
        <div class="row">
              <div class="col-md-4" style="padding:10px">
                 <b> Payment Date </b>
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
             <div class="col-md-4" style="padding:10px">
                   <b>Room No</b>
                  <asp:Label runat="server" ID="roomnolbl" CssClass="form-control"></asp:Label>
              </div>
             
            
        </div>
       
        <div class="row">
            <div class="col-md-4" style="padding:10px">
               
            </div>
            <div class="col-md-4" style="padding:10px">
                 </div>
            <div class="col-md-4" style="padding:10px">
                  <b>AdvancedAmount</b>
                <asp:TextBox runat="server" ID="txtAdvancedAmount" CssClass="form-control"   onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" ToolTip="Rate" 
        Value="0.00" ></asp:TextBox>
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
 

</div>

                              
        <div id="print" runat="server">
    
                                              

 <asp:ImageButton ID="ImgBtnPrint" runat="server" Height="30px" CssClass="ExportBtn65" ImageUrl="../../assets/img/icon/print_icon.gif" Width="30px" onclick="ImgBtnPrint_Click" />
            &nbsp;&nbsp;
         <asp:ImageButton ID="ImgBtnExcel" runat="server" Height="30px" ImageUrl="../../assets/img/icon/excel_icon.gif" Width="30px" onclick="ImgBtnExcel_Click" />
            <br />
  <cc1:exportpanel id="ExportPanel1" runat="server"  BorderWidth="1px"
					BorderStyle="Dotted">
        <asp:Panel ID="Panel2" runat="server" Width="100%" >
              
<div><h2 style="text-align:center"> Advanced Slip </h2></div>


            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/headeropd.png" Width="100%" Height="152px" />
               
            </div>
            <div>

        <table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 10px; height: 100px;">
     <tr>
         <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="Invoice No." ></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lbldischarge"  runat="server" ></asp:Label></b></td>

         <td width="20%"><asp:Label ID="Label48"  runat="server" Text ="IPD No."></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>

       
 </tr>
     <tr>
     
       <td width="20%"><asp:Label ID="Label4"  runat="server" Text ="IPD Date"></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>

       <td width="20%"><asp:Label ID="Label1"  runat="server" Text ="Invoice Date"></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblinvdate"  runat="server"></asp:Label></b></td>

       </tr>
     <tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="Doctor Name"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="20%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="30%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>
</tr>
            </table>
                <table width="100%" border="1">
     <tr>
       <td width="20%" ><asp:Label ID="Label3"  runat="server" Text="Patient Name" ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>

        <td width="15%" class="auto-style1"><asp:Label ID="Label15"  runat="server" Text="Gender" ></asp:Label></td>
        <td width="10%" class="auto-style1"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>

        <td width="15%" class="auto-style1"><asp:Label ID="Label5"  runat="server" Text="Weight" ></asp:Label></td>
        <td width="10%" class="auto-style1"><b> <asp:Label ID="lblWeight" runat="server" ></asp:Label> </b></td>       
    </tr>

    
    <tr>
            <td width="20%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No."></asp:Label></td>
            <td width="30%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
            <td width="15%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
            <td width="10%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
         <td width="15%"><asp:Label ID="lblroom" runat="server" Text="Room Number"></asp:Label></td>
            <td width="10%"><b><asp:Label ID="lblroomnum" runat="server"></asp:Label></b></td>
          
        </tr>
                    </table>
                <table border="1" width="100%">
    <tr>
       <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="addresslbl" runat="server"></asp:Label></b></td>


           </tr>
</table>
     
</div>         
            
                
                       
    <div style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
          <asp:GridView ID="gvList" runat="server" AllowPaging="True" EnableModelValidation="True" AutoGenerateColumns ="false" HeaderStyle-BackColor="YellowGreen" AlternatingRowStyle-BackColor="WhiteSmoke" PageSize="30" OnRowDataBound="gvList_RowDataBound">
                    <AlternatingRowStyle BackColor="WhiteSmoke" />
                    <Columns>
                        <asp:TemplateField HeaderStyle-Width="80px" HeaderText="SR NO" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <%# Container.DataItemIndex + 1 %>
                            </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>
                
                    
                          <asp:TemplateField HeaderStyle-Width="80px" HeaderText="PaymentDate" ItemStyle-Width="300px">
                            <ItemTemplate>
                                <asp:Label ID="lblitemrate" runat="server" Text='<%# Bind("DischargeDate") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="300px" />
                            <ItemStyle Width="300px" />
                        </asp:TemplateField>
                   
                
                      
                        <asp:TemplateField HeaderStyle-Width="80px" HeaderText="Total Amount" ItemStyle-Width="300px">
                            <ItemTemplate>
                                <asp:Label ID="lblToatalAmnt" runat="server" Text='<%# Bind("AdvancedAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="300px" />
                            <ItemStyle Width="300px" />
                        </asp:TemplateField>
            </Columns>
                    <HeaderStyle BackColor="White" />
                   
                </asp:GridView> </div>
          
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

