<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="ListofIpdInvoice.aspx.cs" Inherits="UI_Reception_ListofIpdInvoice" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="asp" %>

<%@ Register TagPrefix="cc1" Namespace="ControlFreak" Assembly="ExportPanel" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    <script language="javascript" type="text/javascript">
        function divexpandcollapse(divname) {
            var div = document.getElementById(divname);
            var img = document.getElementById('img' + divname);
            if (div.style.display == "none") {
                div.style.display = "inline";
                img.src = "../../assets/img/icon/minus.png";
            } else {
                div.style.display = "none";
                img.src = "../../assets/img/icon/plus.png";
            }
        }
   </script>
    <script language="javascript" type="text/javascript">
        function HideShowDiv(Flag1) {

            if (Flag1 == "first") {

                document.getElementById('<%=ShowDiv.ClientID %>').style.display = 'none';
                document.getElementById('<%=ShowDiv.ClientID %>').style.display = 'block';
            }
            else if (Flag1 == "second") {
                document.getElementById('<%=ShowDiv.ClientID %>').style.display = 'block';
                document.getElementById('<%=Div3Rd.ClientID %>').style.display = 'none';
            }

        }

    </script>
 <style type="text/css">
     .FixedHeader
     {
         position: absolute;
         font-weight: bold;
     }

     .style1
     {
         width: 48%;
     }
     .auto-style1
     {
         height: 18px;
     }
 </style>  
    
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
     <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2>
            List of IPD Invoice
        </h2>
           <hr />
      <div id="ShowDiv" runat="server" class="modalPopup">
     <div class="heading">
            Search Pannel <span style="float: right;">
               </span>
       
        </div>
        
        <div class="clr"></div>
          <div class="row">
              <div class="col-md-6">
                  
                    <asp:Label ID="Label21" runat="server" Text="Purchase Order No. : " CssClass="lable-field"></asp:Label>
                   <asp:TextBox ID="txtMemberID" runat="server" CssClass="form-control" Font-Bold="True" ontextchanged="txtMemberID_TextChanged"></asp:TextBox>
              </div>
              <div class="col-md-2"><br />  <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-success" OnClick="btnSearch_Click" /></div>
              <div class="col-md-2"><br />
                     <asp:Button ID="btnViewAll" runat="server" Text="View All" CssClass="btn btn-success" OnClick="btnViewAll_Click" />
              </div>
          </div>
                <hr />
        <div style="height: 500px; overflow: scroll;">
            <asp:GridView ID="gridReqDetails" runat="server" AutoGenerateColumns="False" Width="100%"
                BackColor="White" BorderColor="#999999" EmptyDataText="No record(s) found" BorderStyle="Solid"
                BorderWidth="1px" CellPadding="3" CssClass="table-style" Caption="Product Request List"
                OnRowDataBound="gridReqDetails_RowDataBound">
                <Columns>
                    <asp:TemplateField ItemStyle-Width="20px" HeaderText="Details">
                        <ItemTemplate>
                            <a href="JavaScript:divexpandcollapse('div<%# Eval("InvoiceNo") %>');">
                                <img id='imgdiv<%# Eval("InvoiceNo") %>' width="13px" border="0" src="../../assets/img/icon/plus.png"
                                    alt="Details" />
                            </a>                         
                        </ItemTemplate>
                        <ItemStyle Width="20px"></ItemStyle>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Purchase Order No."
                        ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:Label ID="lblPOrderNo" runat="server" Text='<%# Bind("InvoiceNo") %>'></asp:Label>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Order Date" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:Label ID="lblPOrderDate" runat="server" Text='<%# Bind("POrderDate") %>'></asp:Label>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Net Amount" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:Label ID="lblNetAmount" runat="server" Text='<%# Bind("NetAmount") %>'></asp:Label>
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Print" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:Button ID="btnPrint" runat="server" CssClass="btn btn-success" OnClick="btnPrint_Click"
                                Text="Print" />
                        </ItemTemplate>
                        <HeaderStyle HorizontalAlign="Center" />
                        <ItemStyle HorizontalAlign="Center" />
                    </asp:TemplateField>
                    <asp:TemplateField>
                        <ItemTemplate>
                            <tr>
                                <td colspan="100%">
                                    <div id='div<%# Eval("InvoiceNo") %>' style="display: none; position: relative;">
                                        <asp:GridView ID="gvChildGrid" runat="server" AutoGenerateColumns="false" BorderStyle="Solid"
                                            BorderWidth="2px" BorderColor="#027CC7" GridLines="Both" Width="90%">
                                            <HeaderStyle BackColor="#027CC7" Font-Bold="true" ForeColor="White" />
                                            <AlternatingRowStyle BackColor="White" />
                                            <HeaderStyle BackColor="#6C737D" Font-Bold="true" ForeColor="White" />
                                            <Columns>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="POrdId" Visible="false"
                                                    ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPOrdId" runat="server" Text='<%# Bind("SalesId") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="UserName" Visible="false"
                                                    ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblUserName" runat="server" Text='<%# Bind("PatientName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />            
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="POrderNo" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPOrderNo" runat="server" Text='<%# Bind("InvoiceNo") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Quantity" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblQtyN" runat="server" Text='<%# Bind("NoOfProductReqstd") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                            
                                                 <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Particulars" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblModelNo" runat="server" Text='<%# Bind("ModelNo") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                              
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="ItemRate" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblItemRate" runat="server" Text='<%# Bind("ItemRate") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="GrossAmount"
                                                    ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblGrossAmount" runat="server" Text='<%# Bind("TotalAmount") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                    <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Discount Percent" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblVatAmount" runat="server" Text='<%# Bind("Discountpercent") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Discount Amount" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblVatAmount" runat="server" Text='<%# Bind("DiscountAmount") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <%-- <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="CSTAmount" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCSTAmount" runat="server" Text='<%# Bind("CSTAmount") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>--%>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="Net Amount" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPrice" runat="server" Text='<%# Bind("NetDiscountTotal") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                                    <ItemStyle HorizontalAlign="Center" />
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderStyle-HorizontalAlign="Center" HeaderText="OrderDate" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblReqDate" runat="server" Text='<%# Bind("POrderDate") %>'></asp:Label>
                                                    </ItemTemplate>
                                                    <HeaderStyle HorizontalAlign="Center" />
                                              </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
                             <div id="idprinr" runat="server">

   <div id="Div3Rd" runat="server"   >
        <%----%>
        <div class="heading">
            Invoice Details <span style="float: right;">
                <asp:ImageButton ID="ImageButton2" runat="server" ImageUrl="../../assets/img/icon/cross.png"
                    Height="30px" Width="30px" OnClientClick="HideShowDiv('second');return false;" /></span>
         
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
            <h1 style="text-align:center"> Invoice </h1></div>
           

            <div style="border: thin solid #000000">                
   <asp:Image ID="Image1" runat="server" ImageUrl="../../assets/img/icon/prescriptioheader.png" Width="100%" Height="152px" />

            </div>
            <div>
<table width="100%" style="display: table;visibility:visible; border-right-style: solid; border-left-style: solid; border-right-width: thin; border-left-width: thin; border-right-color: #000000; border-left-color: #000000; padding-bottom: 10px; height: 100px;">
  <tr>
       <td width="20%" ><asp:Label ID="Label13"  runat="server" Text="IPDNo" ></asp:Label>:-</td>
       <td width="30%"><b> <asp:Label ID="lblopd"  runat="server" ></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label15"  runat="server" Text="Gender" ></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblGender" runat="server" ></asp:Label> </b></td>
 </tr>
  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>
  <tr>
       <td width="20%" ><asp:Label ID="Label3"  runat="server" Text="PatientName" ></asp:Label>:-</td>
       <td width="30%"><b> <asp:Label ID="lblcustomers"  runat="server" ></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label4"  runat="server" Text ="Invoice Date"></asp:Label></td>
       <td width="30%"><b> <asp:Label ID="lblinvd"  runat="server"></asp:Label></b></td>
 </tr>
  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>
  <tr>
         <td width="20%"><asp:Label ID="Label67"  runat="server" Text ="MobileNo"></asp:Label> :-</td>
         <td width="30%"><b> <asp:Label ID="lblmobileno"  runat="server"></asp:Label></b></td>
         <td width="20%"><asp:Label ID="Label48"  runat="server" Text ="Invoice No"></asp:Label></td>
         <td width="30%"><b> <asp:Label ID="lblinvno"  runat="server"></asp:Label></b></td>
         <td width="30%"></td>
  </tr>
  <tr>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="20%"></td>
        <td width="30%"></td>
        <td width="30%"></td>
 </tr>
  <tr>
       <td width="20%"><asp:Label ID="Label69" runat="server" Text="Age"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblAge" runat="server"></asp:Label></b></td>
       <td width="20%"><asp:Label ID="Label11"  runat="server" Text ="Address"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblAddress" runat="server"></asp:Label></b></td>
       <td width="30%"></td>
</tr>
  <tr>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="20%"></td>
     <td width="30%"></td>
     <td width="30%"></td>
</tr>
  <tr>
    <td width="20%"><asp:Label ID="Label12" runat="server" Text="DoctorName:"></asp:Label></td>
    <td width="30%"> <b>  <asp:Label ID="lbldoctor" runat="server"></asp:Label></b></td>
    <td width="20%"><asp:Label ID="Label14"  runat="server" Text ="Department"></asp:Label></td>
    <td width="30%"><b> <asp:Label ID="lblDepartment" runat="server"></asp:Label></b></td>
    <td width="30%"></td>
</tr>
</table>
</div>         
            
                       
    <div style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
          <asp:GridView ID="gvList" runat="server" AllowPaging="True" Width="100%" EnableModelValidation="True" AutoGenerateColumns ="false" HeaderStyle-BackColor="YellowGreen" AlternatingRowStyle-BackColor="WhiteSmoke" PageSize="30" OnRowDataBound="gvList_RowDataBound">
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
                      
                       <asp:TemplateField HeaderStyle-Width="80px" HeaderText="HealthCard" ItemStyle-Width="80px">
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
        <td width="20%"><b><asp:Label ID="Label7"  runat="server" Text ="GROSS AMOUNT"></asp:Label></b></td>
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
       <td width="20%"><b><asp:Label ID="Label43"  runat="server" Text="ExtraCharges"></asp:Label></b></td>
       <td width="30%"><b> <asp:Label ID="lblExtrachrg" runat="server"></asp:Label></b></td>
       <td width="30%"></td>
    </tr>
   <tr>
       <td width="20%"><asp:Label ID="Label45" Visible="false"  runat="server" ></asp:Label></td>
       <td width="30%"><asp:Label ID="Label46" Visible="false"  runat="server" ></asp:Label></td>
       <td width="20%"><asp:Label ID="Label49" runat="server"   Text="TOTAL AMOUNT" Font-Bold="True"></asp:Label></td>
       <td width="30%"><b><asp:Label ID="lblNetTotal"  runat="server"></asp:Label></b></td>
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
    <div>
        <table>
            <tr>
                <td style="text-align:left">Remarks : <asp:Label runat="server" ID="remarkslbl"></asp:Label></td>
                <td style="text-align:right">Added By : <asp:Label runat="server" ID="addedbylbl"></asp:Label></td>
            </tr>
        </table>
        <table width="100%"   style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
       <tr> 
		  <td colspan="5" style="text-align:left;" >
		  <h4 style="font-size:17px;">Term&amp; Conditions:</h4>
		  <p style="font-size:14px;"><b> 1. Goods once sold cannot be  exchanged..</b><br />
		  <b >2. Any payment failure during given time will be responsibility of Customer.</b><br />
          <b >3. Subject to Jurisdiction of Darbhanga, Bihar.</b><br />
		   </p>
		  </td>
		  
		  </tr>
<%--</table>
</div>  --%>

<%--<table width="100%"  style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
--%><tr>
<td width="20%">
    &nbsp;</td>
<td width="30%">
    &nbsp;</td>
    <td width="20%">
        &nbsp;</td>
<td width="30%" >
      
 
    </td>

<td width="30%">
        
     &nbsp;
    </td>
</tr>
<tr>
<td width="20%">
 
    </td>
<td width="30%">
 
    </td>
      <td width="20%">
          &nbsp;</td>
<td width="30%">
    
    &nbsp;</td>

<td width="30%">
        
  
</td>
</tr>
<tr>
<td width="20%">
         
    </td>
<td width="30%">
     
    </td>
      <td width="20%">
          &nbsp;</td>
<td width="30%">
    
    </td>

<td width="30%">
         
  
</td>
</tr>
<tr>
<td width="20%">
   
    </td>
<td width="30%">

    </td>
      <td width="20%">
           </td>
<td width="30%">
   
      Authorized Signatory<br /> 
     
</td>

<td width="30%">
    
</td>
</tr>

<tr>
<td width="20%">
    
    </td>
<td width="30%">

    </td>
      <td width="20%">
          &nbsp;</td>
<td width="30%">
   
    
      
</td>

<td width="30%">
    
</td>
</tr>
<tr>
<td width="20%">
    &nbsp;</td>
<td width="30%">
    &nbsp;</td>
      <td width="20%">
          &nbsp;</td>
<td width="30%">
    
    
    &nbsp;
</td>

<td width="30%">
  
    </td>
</tr>

</table>
</div>
            <div>
<table width="100%"   style="border: thin solid #000000; line-height: normal; vertical-align: text-bottom; text-align: right;">
 <tr > 
		  <td style="text-align:left;" >
		  <h4 style="font-size:17px;">Decleration</h4>
		  <p style="font-size:14px;"><b> We Declares that this invoice showes the actual price 
              of the goods described and that all particulars true &amp; correct</b><br />
		  <b> This is a Computer generated invoice.</b></p>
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
            </div>
         </div>

     </asp:Content>  

 

