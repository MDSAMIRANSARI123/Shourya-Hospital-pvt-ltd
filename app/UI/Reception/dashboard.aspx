<%@ Page Title="" Language="C#" MasterPageFile="~/app/UI/Reception/reception.master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="UI_Reception_dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        hr {
        
            padding:2px;
            margin:2px;
            color:red;
            border-color:aquamarine;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
        <h2 style="background-color:#2c961d!important;text-align:center;color:yellow">
           Dashboard
        </h2>
<div class="row">
    <div class="col-md-9" style="background-color:aquamarine;padding:10px">
    
	           <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total Patient  </p><hr /><p style="color:yellow;text-align:center;font-size:20px"> <asp:Label runat="server" ID="lbltotalpatient"></asp:Label></p>
               
          
        </div>
            <br />
        </div>   
	           <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today's Patient </p><hr /><p style="color:yellow;text-align:center;font-size:20px"> <asp:Label runat="server" ID="lbltodaypatient"></asp:Label></p>
               
           
        </div>
            <br />
        </div>  
               <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total OPD Invoice</p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lbltotalopdpatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>   
               <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today's OPD Invoice</p><hr /><p style="color:yellow;text-align:center;font-size:20px"> <asp:Label runat="server" ID="lbltodayopdpatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>    
               <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Total IPD Invoice</p><hr /><p style="color:yellow;text-align:center;font-size:20px"> <asp:Label runat="server" ID="lblipdPatient"></asp:Label>
               
            </p>
        </div>
            <br />
        </div>    
               <div class="col-md-4">
        <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
                Today's IPD Invoice </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lbltodayipd"></asp:Label>
               
            </p>
        </div>
            <br />
            </div>          
               <div class="col-md-6">
         <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Total IPD Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lblipdcollection"></asp:Label>
               
            </p>
              
        </div>
            <br />
            </div>
               <div class="col-md-6">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Total OPD Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lblopdcollection"></asp:Label>
               
            </p>
               
        </div>
                   <br />
                   </div>
               <div class="col-md-6">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Today OPD Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lbltodayopdcollection"></asp:Label>
               
            </p>
             
        </div>
                   <br />
                   </div>
               <div class="col-md-6">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Today IPD Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lbltodayipdcollection"></asp:Label>
               
            </p>
                
        </div> <br />
                </div>
        </div>

       <div class="col-md-3" style="background-color:whitesmoke;padding:10px">
               <div class="col-md-12">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span> 
               </center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Total Advanced Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lblTotalAdvanced"></asp:Label>
               
            </p>
                
        </div> <br />
     </div>
               <div class="col-md-12">
             <div style="background:#264d6a;color:#fff;padding:14px">
           <center> <span class="glyphicon glyphicon-briefcase" style="padding:14px;font-size:25px"></span></center>
            <p style="font-family:Verdana;font-size:15px;text-align:center">
               Today's Advanced Collection </p><hr /><p style="color:yellow;text-align:center;font-size:20px">  <asp:Label runat="server" ID="lblTodayAdvanced"></asp:Label>
            </p>     
        </div> <br />
                </div>
           </div>
            </div>
                    </div>
                </div>
            </div>
          </div>
       </div>
    
      
</asp:Content>

