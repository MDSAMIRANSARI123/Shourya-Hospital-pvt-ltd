<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="ipdfee.aspx.cs" Inherits="UI_Reception_ipdfee" %>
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
    <div>
 <asp:ToolkitScriptManager ID="ToolkitScriptManager1" runat="server">
 </asp:ToolkitScriptManager>
</div>
     <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Always" ChildrenAsTriggers="true">
                        <ContentTemplate>
  
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                             <div id="ipddivform" runat="server" >
        <h2>
           Discharge Bill
        </h2>
    
                             <hr />
                             <br />
        <div class="row">
             <div class="col-md-4">
                 <b> IPD No</b>
                 <asp:TextBox runat="server" ID="opdnotxt" CssClass="form-control"   AutoPostBack="true" ontextchanged="opdnotxt_TextChanged"></asp:TextBox>
             </div>
             <div class="col-md-4">
                 <b> Health Card</b>
                           <asp:TextBox runat="server" ID="txthealthcard" CssClass="form-control"   AutoPostBack="true"  OnTextChanged="txthealthcard_TextChanged"></asp:TextBox>

                 
             </div>
            <div class="col-md-4">
                 <b> Invoice Date </b>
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

        </div>
        <hr />
                             <h4>Patient Details</h4><br />
          <div class="row">
              <div class="col-md-4">
                  <b>Patient Name</b>
                  <asp:Label runat="server" ID="pnamelbl" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                  <b>IPD Time</b>
                    <asp:Label runat="server" ID="lblopdtime" CssClass="form-control"></asp:Label>
              </div>
              <div class="col-md-4">
                    <b>Mobile No</b>
                    <asp:Label runat="server" ID="lblmobile" CssClass="form-control"></asp:Label>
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
                     <b>Aadhar No</b>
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
              <div class="col-md-4">
                  <b>Room Number</b>
                  <asp:Label runat="server" ID="roomnumlbl" CssClass="form-control"></asp:Label>
              </div>
        </div>
        <hr />
                             <h4>Add Service Details</h4>
                             <br />
      
                             <div class="row">
                                  <div class="col-md-4" style="padding:5px">
                                      <b>Service Name</b>
                                      <asp:DropDownList runat="server" ID="serviceddl" CssClass="form-control"  AutoPostBack="true"
                                          onselectedindexchanged="serviceddl_SelectedIndexChanged"></asp:DropDownList>
                                  </div>
                                  <div class="col-md-2" style="padding:5px">
                                      <b>Rate</b>
                                   <asp:TextBox ID="txtRate" runat="server" CssClass="form-control"  AutoPostBack="true" onblur="if(this.value=='')this.value=this.defaultValue;"  onfocus="if(this.value==this.defaultValue)this.value='';"  onkeypress="return isNumberKey(event);" style="text-align:right" ToolTip="Rate" Value="0.00"   ></asp:TextBox>
                                   <asp:TextBox Visible="false" ID="txtRateses" runat="server" CssClass="form-control"  AutoPostBack="true" onblur="if(this.value=='')this.value=this.defaultValue;"  onfocus="if(this.value==this.defaultValue)this.value='';"  onkeypress="return isNumberKey(event);"   style="text-align:right" ToolTip="Rate"   ontextchanged="txtRateses_TextChanged" value="0.00"  ></asp:TextBox>
                                  </div>
                                  <div class="col-md-2" style="padding:5px">
                                     <b>Discount(%)</b>
                                   <asp:TextBox ID="txtdiscountPer" runat="server" CssClass="form-control" 
     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" ToolTip="Discount%" Value="0.00" ></asp:TextBox>
                                    </div>
                                  <div class="col-md-2" style="padding:5px">
                                     <b>Quantity</b>
                                      <asp:TextBox ID="txtQty" runat="server" CssClass="form-control" 
     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" 
        ToolTip="Quantity" Value="1"  ></asp:TextBox>
                     
                                  </div>
                                  <div class="col-md-2" style="padding:5px">
                                  <b> Gst (%)</b>
                                  <asp:TextBox ID="TxtGst" runat="server" CssClass="form-control" 
     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" ToolTip="Gst%" 
        Value="0.00"  ></asp:TextBox>
                                  </div>
                                  <div class="col-md-2" style="padding:5px">
                                  <b> IGst(%)</b>
                                  <asp:TextBox ID="txtigst" runat="server" CssClass="form-control" 
     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" ToolTip="IGst%" 
        Value="0.00"  ></asp:TextBox>
                                  </div>
                                  <div class="col-md-2" style="padding:5px">
                                      <b><br /></b>
                                      <asp:Button runat="server" ID="addbtn" Text="Add" CssClass="btn btn-success" 
                                          onclick="addbtn_Click" />
                                  </div>
                             </div>

                             <hr />
                             <h4>List Of Service Added</h4>
                             <br />

                            <asp:Panel ID="Panel3" runat="server" ScrollBars="Auto" Width="100%">

  <asp:GridView ID="gvPaymentReceive" runat="server" AllowPaging="false" 
            AllowSorting="false" AutoGenerateColumns="False"
            BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px"
            CellPadding="3" EmptyDataText="No record(s) found" 
        CssClass="table-style" Width="100%"
            Font-Bold="True"  
            >

             
            <RowStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
            <Columns>
                <asp:TemplateField HeaderText="Edit" HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <center>
                            <asp:Button ID="edit" runat="server" Text="Edit" Width="80px" CssClass="normal-button" OnClick="edit_Click"
                                ToolTip="Edit this records" />
                        </center>
                    </ItemTemplate>
                    <HeaderStyle Width="100px"></HeaderStyle>
                </asp:TemplateField>
                <%--OnClick="delete_Click"--%>
                <asp:TemplateField HeaderText="Delete" ShowHeader="False">
                                <ItemTemplate>
                                    <asp:Button ID="btnDelete" runat="server" CausesValidation="false" 
                                        CommandName="Delete" CssClass="normal-button2"
                                        Text="Delete" onclick="btnDelete_Click" />
                                </ItemTemplate>
                            </asp:TemplateField>
               
                
                
               
        
            
                 
                <asp:TemplateField HeaderText="Service Name" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblModel" runat="server" Text='<%# Bind("Service") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
              
            
                     
                 <asp:TemplateField HeaderText="Quantity" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblQuantity" runat="server" Text='<%# Bind("Qty") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                 <asp:TemplateField HeaderText="Rate" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblRate" runat="server" Text='<%# Bind("ItemRate") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                
                 <asp:TemplateField HeaderText=" Amount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblTotalAmount" runat="server" Text='<%# Bind("TotalAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>    
                 <asp:TemplateField HeaderText="Discount%" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lbldiscountper" runat="server" Text='<%# Bind("Discountpercent") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField> 
                  <asp:TemplateField HeaderText="DiscountAmount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblDiscountAmount" runat="server" Text='<%# Bind("DiscountAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="GrossAmount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblgrossAmount" runat="server" Text='<%# Bind("GrossAmounts") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                
                 <asp:TemplateField HeaderText="Gst(%)" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblGst" runat="server" Text='<%# Bind("Gst") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="GstAmount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblGstAmount" runat="server" Text='<%# Bind("GstAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                 <asp:TemplateField HeaderText="IGst(%)" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lbliGst" runat="server" Text='<%# Bind("igstpercent") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="IGstAmount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lbliGstAmount" runat="server" Text='<%# Bind("igstAmount") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                  <asp:TemplateField HeaderText="Total Amount" HeaderStyle-HorizontalAlign="Left" 
                    HeaderStyle-Width="100px">
                    <ItemTemplate>
                        <asp:Label ID="lblNetDiscount" runat="server" Text='<%# Bind("NetDiscountTotal") %>'></asp:Label>
                    </ItemTemplate>
                    <HeaderStyle HorizontalAlign="Left" />
                </asp:TemplateField>
                
                
               
                
            </Columns>
            <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
            <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" />
            <SelectedRowStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
            <HeaderStyle BackColor="#383F3F" Font-Bold="True" ForeColor="#F7F7F7" />
            <AlternatingRowStyle BackColor="#F7F7F7" />
        </asp:GridView>                      
                       
                  
                    </asp:Panel>



                             <hr />
        <div class="row">
            <div class="col-md-2" style="padding:4px">
                <b>Gross Amount</b>
                <asp:Label ID="lblGrossAmount" CssClass="form-control" runat="server" Text="0.00"></asp:Label>

            </div>
            <div class="col-md-2" style="padding:4px">
                <b>Discount(Rs/-)</b>
                 <asp:TextBox ID="txtDiscount" runat="server" CssClass="form-control" Width="80%" 
     onblur="if(this.value=='')this.value=this.defaultValue;" 
                                        onfocus="if(this.value==this.defaultValue)this.value='';" 
                                        onkeypress="return isNumberKey(event);"  
                                        style="text-align:right" ToolTip="Discount" Value="0.00" 
        AutoPostBack="True" ontextchanged="txtDiscount_TextChanged"></asp:TextBox>
            </div>
             <div class="col-md-2" style="padding:4px">
                 <b>Extra Charge</b>
                  <asp:TextBox ID="txtExtraCharges" runat="server" CssClass="form-control" Width="80%" AutoPostBack="True" onblur="if(this.value=='')this.value=this.defaultValue;" onfocus="if(this.value==this.defaultValue)this.value='';" onkeypress="return isNumberKey(event);"  style="text-align:right" ToolTip="Rate" Value="0.00" ontextchanged="txtExtraCharges_TextChanged"></asp:TextBox>
            </div>
            <div class="col-md-2" style="padding:4px">
                <b>(CGST+SGST)</b>
                <asp:Label ID="lblVatAmount" CssClass="form-control" runat="server" Text="0.00"></asp:Label>
                </div>
             <div class="col-md-2" style="padding:4px">
                <b>IGST Amount</b>
               <asp:Label ID="lbligst" CssClass="form-control" runat="server" Text="0.00"></asp:Label>
                </div>
             <div class="col-md-2" style="padding:4px">
                <b>Net Amount</b>
               <asp:Label ID="lblNetAmount" CssClass="form-control" runat="server" Text="0.00"></asp:Label>
                </div>
        </div>
                             <hr />
                             <p><b>Payment Detals</b></p>

 
                             
    <div class="row">
         <div class="col-md-4" style="padding:10px">
            <b>Advanced Amount</b>
            <asp:TextBox ID="txtAdvancedAmount" runat="server" CssClass="form-control" onblur="if(this.value=='')this.value=this.defaultValue;" onfocus="if(this.value==this.defaultValue)this.value='';" onkeypress="return isNumberKey(event);" style="text-align:right"  Value="0.00" TabIndex="10"></asp:TextBox>
        </div>
         <div class="col-md-4" style="padding:10px">
            <b>Cash Amount</b>
            <asp:TextBox ID="txtCashAmount" runat="server" CssClass="form-control" onblur="if(this.value=='')this.value=this.defaultValue;" onfocus="if(this.value==this.defaultValue)this.value='';" onkeypress="return isNumberKey(event);" style="text-align:right"  Value="0.00" TabIndex="10"></asp:TextBox>
        </div>
         <div class="col-md-4" style="padding:10px" style="padding:10px">
             <b>Bank Name</b>
              <asp:TextBox ID="ddlbank" runat="server" CssClass="form-control" AutoPostBack="True" Width="100%" TabIndex="11"></asp:TextBox>
          </div>
         <div class="col-md-4" style="padding:10px">
             <b>Cheque Amount</b>
              <asp:TextBox ID="txtChequeAmount" runat="server" CssClass="form-control" onblur="if(this.value=='')this.value=this.defaultValue;" onfocus="if(this.value==this.defaultValue)this.value='';" onkeypress="return isNumberKey(event);"  style="text-align:right"  Value="0.00" TabIndex="12"></asp:TextBox>
   
         </div>
         <div class="col-md-4" style="padding:10px">
             <b>Cheque No.</b>
              <asp:TextBox ID="txtChequeNo" runat="server" Width="100%" CssClass="form-control" TabIndex="13"></asp:TextBox>    
         </div>
         <div class="col-md-4" style="padding:10px">
             <b>Cheque Date</b>
              <asp:TextBox ID="txtChequeDate" runat="server" ValidationGroup="save"  CssClass="form-control"
        TabIndex="14" ></asp:TextBox><asp:CalendarExtender ID="txtCDate_CalendarExtender" runat="server" 
                                        Enabled="True" Format="dd/MM/yyyy" TargetControlID="txtChequeDate">
                                    </asp:CalendarExtender>
                                     <br />
                                      <span class="color">[ DD/MM/YYYY ]</span> <br />
                                       <asp:RegularExpressionValidator ID="RegularExpressionValidator1" 
                                            runat="server" 
                                            ValidationExpression="^(((((0[1-9])|(1\d)|(2[0-8]))\/((0[1-9])|(1[0-2])))|((31\/((0[13578])|(1[02])))|((29|30)\/((0[1,3-9])|(1[0-2])))))\/((20[0-9][0-9])|(19[0-9][0-9])))|((29\/02\/(19|20)(([02468][048])|([13579][26]))))$ "
                                             ControlToValidate="txtChequeDate" ValidationGroup="save"
                 ErrorMessage="Invalid Date Format" SetFocusOnError="True">
                 </asp:RegularExpressionValidator>
         </div>
    </div>
    <div class="row">
        <div class="col-md-8">&nbsp;</div>
        
         <div class="col-md-2">
             <br />
               <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success" Text="Save" onclick="btnSave_Click" TabIndex="15" />
         </div>
         <div class="col-md-2">
             <br />
              <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-success" Text="Print" onclick="btnPrint_Click" />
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
            <h1 style="text-align:center"> Discharge Bill </h1></div>


            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/headeropd.png" Width="100%" Height="132px" />
                
            </div>
            <div>
<table width="100%" border="1" style="display: table; visibility: visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 10px; height: 100px;">
 <tr>
       <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="IPD No." ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblopd"  runat="server" ></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label48"  runat="server" Text ="Invoice No."></asp:Label></td>
       <td width="15%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
       <td width="10%"><asp:Label ID="Label15"  runat="server" Text="Room No" ></asp:Label></td>
       <td width="15%"><b> <asp:Label ID="lblroomno" runat="server" ></asp:Label> </b></td>
 </tr>
<%--  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>

  <tr>
        <td width="20%" ><asp:Label ID="Label3"  runat="server" Text="Patient Name" ></asp:Label></td>
        <td width="30%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>

        <td width="10%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
        <td width="15%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>

        <td width="10%"><asp:Label ID="Label16"  runat="server" Text="Gender" ></asp:Label></td>
        <td width="15%"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>

        
 </tr>

<%-- <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>
 <tr>
           <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
         <td width="30%"><b><asp:Label ID="lblAddress" runat="server"></asp:Label></b></td>
         <td width="10%"><asp:Label ID="Label67"  runat="server" Text ="Mobile No."></asp:Label></td>
         <td width="15%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
        
        
        <td width="10%"><asp:Label ID="Label4"  runat="server" Text ="Invoice Date"></asp:Label></td>
        <td width="15%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
  </tr>
<%--  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>--%>


<%--<tr>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="30%"></td>
</tr>--%>

<tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="Doctor Name"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="10%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="15%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>
    <td width="10%"></td>
     <td width="15%"></td>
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
                         <asp:TemplateField HeaderStyle-Width="500px" HeaderText="Service Name" ItemStyle-Width="500px">
                            <ItemTemplate>
                                <asp:Label ID="lblparticulars" runat="server" Text='<%# Bind("Particulars") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle HorizontalAlign="Left" />
                            <ItemStyle Width="500px" />
                        </asp:TemplateField>
                         
                    
                          <asp:TemplateField HeaderStyle-Width="80px" HeaderText="Price" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <asp:Label ID="lblitemrate" runat="server" Text='<%# Bind("ItemRate") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>
                        <asp:TemplateField HeaderStyle-Width="80px" HeaderText="Qty" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <asp:Label ID="lblquantity" runat="server" Text='<%# Bind("Qty") %>'></asp:Label>
                                        </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>
                              
                   <asp:TemplateField HeaderStyle-Width="80px" HeaderText="Health Card" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <asp:Label ID="lbldiscamnt" runat="server" Text='<%# Bind("DiscountAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>
                      
                        <asp:TemplateField HeaderStyle-Width="80px" HeaderText="Total Amount" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <asp:Label ID="lblToatalAmnt" runat="server" Text='<%# Bind("NetDiscountTotal") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>
                      
                  <%-- <asp:TemplateField HeaderStyle-Width="80px" HeaderText="DiscAmnt" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <asp:Label ID="lbldiscamnt" runat="server" Text='<%# Bind("DiscountAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="80px" />
                            <ItemStyle Width="80px" />
                        </asp:TemplateField>--%>
                            
                  <%-- <asp:TemplateField HeaderStyle-Width="80px" HeaderText="GrossAmnt" ItemStyle-Width="100px">
                            <ItemTemplate>
                                <asp:Label ID="lblGrossAmount" runat="server" Text='<%# Bind("GrossAmounts") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="100px" />
                            <ItemStyle Width="100px" />
                        </asp:TemplateField>--%>
                        
                      <%--  <asp:TemplateField HeaderStyle-Width="80px" HeaderText="TaxAmount" ItemStyle-Width="100px">
                            <ItemTemplate>
                                <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Bind("GstAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="100px" />
                            <ItemStyle Width="100px" />
                        </asp:TemplateField>
                          --%>
                       <%-- <asp:TemplateField HeaderStyle-Width="300px" HeaderText="CGST|Amount" ItemStyle-Width="300px">
                            <ItemTemplate>
                                <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Bind("CGST") %>'></asp:Label>%|
                                 <asp:Label ID="lblcgstAmount" runat="server" Text='<%# Bind("CgstAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="300px" />
                            <ItemStyle Width="300px" />
                        </asp:TemplateField>
                          
                        <asp:TemplateField HeaderStyle-Width="300px" HeaderText="SGST|Amount" ItemStyle-Width="300px">
                            <ItemTemplate>
                                <asp:Label ID="lblTaxAmount" runat="server" Text='<%# Bind("SGST") %>'></asp:Label>%|
                                 <asp:Label ID="Label2" runat="server" Text='<%# Bind("SgstAmount") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="300px" />
                            <ItemStyle Width="300px" />
                        </asp:TemplateField>--%>
                     <%--   <asp:TemplateField HeaderStyle-Width="200px" HeaderText="TotalAmount" ItemStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblTaxableValue" runat="server" Text='<%# Bind("NetDiscountTotal") %>'></asp:Label>
                            </ItemTemplate>
                            <HeaderStyle Width="200px" />
                            <ItemStyle Width="200px" />
                        </asp:TemplateField>--%>
                    </Columns>
                    <HeaderStyle BackColor="White" />
                   
                </asp:GridView> </div>
  
           <div>
<table width="100%"   style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
       <tr> 
		  <td style="text-align:left;" >
		  <h4 style="font-size:17px;"></h4>
		  <p style="font-size:14px;"><b> </b><br />
		  <b></b></p>
		  </td>
		  </tr>
    </table>
</div> 
             
 
            <div>
<table style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;width:100%">
      
    <tr>
        <td width="20%" ><asp:Label ID="Label5" Visible="false"  runat="server" ></asp:Label></td>
        <td width="30%"><asp:Label ID="Label6" Visible="false"  runat="server" ></asp:Label></td>
        <td width="20%"><b><asp:Label ID="Label7"  runat="server" Text ="Gross Amount"></asp:Label></b></td>
        <td width="30%"><b> <asp:Label ID="lblGrosamt"  runat="server"></asp:Label></b></td>
        <td width="30%"></td>
    </tr>
    <tr>
        <td width="20%"><asp:Label ID="Label8" Visible="false"  runat="server" ></asp:Label></td>
        <td width="30%"><asp:Label ID="Label40"  runat="server"></asp:Label></td>
        <td width="20%"><b><asp:Label ID="Label44"  runat="server" Text ="Discount"></asp:Label></b></td>
        <td width="30%"><b> <asp:Label ID="lbldiscount"  runat="server"></asp:Label></b></td>
        <td width="30%"></td>
    </tr>
     <tr>
       <td width="20%"><asp:Label ID="Label41" Visible="false"  runat="server" ></asp:Label></td>
       <td width="30%"><asp:Label ID="Label42" Visible="false"  runat="server" ></asp:Label></td>
       <td width="20%"><b><asp:Label ID="Label43"  runat="server" Text="Extra Charges"></asp:Label></b></td>
       <td width="30%"><b> <asp:Label ID="lblExtrachrg" runat="server"></asp:Label></b></td>
       <td width="30%"></td>
    </tr>
     <tr>
     <td width="20%"><asp:Label ID="Label30" Visible="false"  runat="server" ></asp:Label></td>
     <td width="30%"><asp:Label ID="Label31" Visible="false"  runat="server" ></asp:Label></td>
     <td width="20%"><asp:Label ID="Label61" runat="server"   Text="Dues Amount" Font-Bold="True"></asp:Label></td>
     <td width="30%"><b>  <asp:Label ID="lblduesamount"  runat="server"></asp:Label></b></td>
     <td width="30%"></td>
 </tr>
   <tr>
       <td width="20%"><asp:Label ID="Label45" Visible="false"  runat="server" ></asp:Label></td>
       <td width="30%"><asp:Label ID="Label46" Visible="false"  runat="server" ></asp:Label></td>
       <td width="20%"><asp:Label ID="Label49" runat="server"   Text="Total Amount" Font-Bold="True"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblNetTotal"  runat="server"></asp:Label></b></td>
       <td width="30%"></td>
   </tr>
     <tr>
      <td width="20%"><asp:Label ID="Label1" Visible="false"  runat="server" ></asp:Label></td>
      <td width="30%"><asp:Label ID="Label2" Visible="false"  runat="server" ></asp:Label></td>
      <td width="20%"><asp:Label ID="Label10" runat="server"   Text="Advanced Amount" Font-Bold="True"></asp:Label> </td>
      <td width="30%"><b>  <asp:Label ID="lblAdvancedAmount"  runat="server"></asp:Label></b></td>
      <td width="30%"></td>
  </tr>
   <tr>
      <td width="20%"><asp:Label ID="Label18" Visible="false"  runat="server" ></asp:Label></td>
      <td width="30%"><asp:Label ID="Label19" Visible="false"  runat="server" ></asp:Label></td>
      <td width="20%"><asp:Label ID="Label9" runat="server"   Text="Payment Amount" Font-Bold="True"></asp:Label> </td>
      <td width="30%"><b>  <asp:Label ID="lblpayamount"  runat="server"></asp:Label></b></td>
      <td width="30%"></td>
  </tr>
 
</table>
</div>         
<div>
<table width="100%"   style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
        <tr> 
		  <td style="text-align:left;"><h4 style="font-size:17px;"></h4><p style="font-size:14px;text-align:left"><b>Amount (in words) :</b><b><asp:Label ID="lblWords" runat="server"></asp:Label>  </b><br /><b></b></p> </td>
       </tr>
    </table>
</div>          
  
    </asp:Panel>
               </cc1:exportpanel>
  &nbsp;</div>

                       
                             <hr />


        </div>
                    </div>
                </div>
            </div>
          </ContentTemplate>
                              <Triggers>
<asp:PostBackTrigger ControlID="ImgBtnPrint" />
<asp:PostBackTrigger ControlID="ImgBtnExcel" />
<asp:PostBackTrigger ControlID="btnSave" />
<asp:PostBackTrigger ControlID="btnPrint" />
</Triggers>

                              </asp:UpdatePanel>
</asp:Content>

