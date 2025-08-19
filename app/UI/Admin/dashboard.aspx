<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Admin/admin.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="UI_Admin_dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
                             <div class="row">
                                 <div class="col-md-3">
                                       <h2>
          Dashboard
        </h2>
                               
                                 </div>
                                 <div class="col-md-4">
                                     <img src="../../assets/img/LOGO1.png" class="image-responsive-width" />
                                 </div>
                             </div>
      
           <hr />
<div class="row">
    
	       <div class="col-md-3">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total Patient: <asp:Label runat="server" ID="lbltotalpatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>   
           
           
	       <div class="col-md-3">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today'S Patient: <asp:Label runat="server" ID="lbltodaypatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>  

          <div class="col-md-3">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total OPD Invoice: <asp:Label runat="server" ID="lbltotalopdpatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>    

          <div class="col-md-3">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today's OPD Invoice: <asp:Label runat="server" ID="lbltodayopdpatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>    


          <div class="col-md-3">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total IPD Invoice: <asp:Label runat="server" ID="lblipdPatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>    
          <div class="col-md-3">
          <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today's IPD Invoice: <asp:Label runat="server" ID="lbltodayipd"></asp:Label>
               
            </p>
       </div>
            <br />
        </div> 
             
              <div class="col-md-3">
         <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Total IPD Collection : <asp:Label runat="server" ID="lblipdcollection"></asp:Label>
               
            </p>
       </div>
            <br />
        </div> 
           <div class="col-md-3">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Total OPD Collection : <asp:Label runat="server" ID="lblopdcollection"></asp:Label>
               
            </p>
       </div>
            <br />
        </div> 
         <div class="col-md-3">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Today's OPD Collection : <asp:Label runat="server" ID="lbltodayopdcollection"></asp:Label>
               
            </p>
        </div>
            <br />
        </div> 
        <div class="col-md-3">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Today's IPD Collection : <asp:Label runat="server" ID="lbltodayipdcollection"></asp:Label>
               
            </p>
       </div>
            <br />
        </div> 
          </div>
                    </div>
                    </div>
                </div>
            </div>
        </div>
    
</asp:Content>

