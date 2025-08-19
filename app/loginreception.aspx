<%@ Page Title="" Language="C#" MasterPageFile="~/app/webhospital.master" AutoEventWireup="true" CodeFile="loginreception.aspx.cs" Inherits="loginreception" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="contact_section layout_padding">
    	<div class="container-fluid">
    		<div class="row" style="margin-top:100px">
   
                <div class="col-lg-9 col-lg-offset-2">
                   
                        
                         <div  style="background:#fff;padding:60px; border: 2px solid #fff; box-shadow: 1px 3px 12px 4px #988f8f;">
                    
      
        <div class="row">

            <div class="col-md-4">&nbsp;</div>
            <div class="col-md-4" style="background-color:#71d944;border:1px #f2d8d8">

                  <h2 style="color:yellow">
          Login
        </h2>
                <asp:Label runat="server" ID="lblmsg"></asp:Label>

    
                             <hr />
                             <br />
                 <div class="row">
                    <div class="col-md-12">
                        &nbsp;
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-12">

                        <b style="color:white">UserId</b>
                        <asp:TextBox runat="server" ID="useridtxt" CssClass="form-control" placeholder="UserId"></asp:TextBox>
                    </div>
                </div>
                 <div class="row">
                    <div class="col-md-12">
                        &nbsp;
                    </div>
                </div>
                 <div class="row">
                    <div class="col-md-12">
                        <b style="color:white">Password</b>
                        <asp:TextBox runat="server" ID="passwordtxt" CssClass="form-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                    </div>
                </div>
                 <div class="row">
                    <div class="col-md-12">
                        &nbsp;
                    </div>
                </div>
                 <div class="row">
                    <div class="col-md-12">
                       <b>&nbsp;</b>
                        <asp:Button runat="server" ID="btnsubmit" Text="Login" CssClass="btn-success" OnClick="btnsubmit_Click" />
                    </div>
                </div>
                 <div class="row">
                    <div class="col-md-12">
                        &nbsp;
                    </div>
                </div>
            </div>
            <div class="col-md-4">&nbsp;</div>



            </div>
                             </div>
                    </div>
                </div>
            </div>
         </div>

</asp:Content>

