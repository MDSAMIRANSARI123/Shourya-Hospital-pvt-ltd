<%@ Page Title="" Language="C#" MasterPageFile="~/shaurya.master" AutoEventWireup="true" CodeFile="appoinment.aspx.cs" Inherits="appoinment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    
<section class="page-title bg-1">
  <div class="overlay"></div>
  <div class="container">
    <div class="row">
      <div class="col-md-12">
        <div class="block text-center">
          <span class="text-white">Book your date</span>
          <h1 class="text-capitalize mb-5 text-lg">Appointment</h1>

          <!-- <ul class="list-inline breadcumb-nav">
            <li class="list-inline-item"><a href="index.html" class="text-white">Home</a></li>
            <li class="list-inline-item"><span class="text-white">/</span></li>
            <li class="list-inline-item"><a href="#" class="text-white-50">Book your Seat</a></li>
          </ul> -->
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section appoinment">
	<div class="container">
		<div class="row align-items-center">
			<div class="col-lg-6 ">
				<div class="appoinment-content">
					
                    <img src="images/clinic/t7.png" atl="online appointment shourya hospital" class="img-responsive" />
					<%--<div class="emergency">
						<h2 class="text-lg"><i class="icofont-phone-circle text-lg"></i></h2>
					</div>--%>
				</div>
			</div>
			<div class="col-lg-6 col-md-10 ">
				<div class="appoinment-wrap mt-5 mt-lg-0">
					<h2 class="mb-2 title-color">Book Appointment</h2>
<%--					<p class="mb-4">Mollitia dicta commodi est recusandae iste, natus eum asperiores corrupti qui velit . Iste dolorum atque similique praesentium soluta.</p>--%>
					     <form id="#" class="appoinment-form" method="post" action="#">
                    <div class="row">
                         <%--<div class="col-lg-6">
                            <div class="form-group">
                                <select class="form-control" id="exampleFormControlSelect1">
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                  <option></option>
                                </select>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="form-group">
                                <select class="form-control" id="exampleFormControlSelect2">
                                 
                                </select>
                            </div>
                         
                        </div>--%>
                        <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox3" CssClass="form-control" placeholder="name"></asp:TextBox>
                               <%-- <input name="date" id="Text1" type="text" class="form-control" placeholder="name">--%>
                            </div>
                        </div>

                        <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox1" CssClass="form-control" placeholder="Email-id"></asp:TextBox>
                               <%-- <input name="date" id="Text2" type="text" class="form-control" placeholder="Email-Id">--%>
                            </div>
                        </div>

                         <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox2" CssClass="form-control" placeholder="dd/mm/yyyy"></asp:TextBox>
                               <%-- <input name="date" id="date" type="text" class="form-control" placeholder="dd/mm/yyyy">--%>
                            </div>
                        </div>

                        <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox4" CssClass="form-control" placeholder="Time"></asp:TextBox>
                              <%--  <input name="time" id="time" type="text" class="form-control" placeholder="Time">--%>
                            </div>
                        </div>
                         <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox5" CssClass="form-control" placeholder="Phone Number"></asp:TextBox>
                               <%-- <input name="name" id="name" type="text" class="form-control" placeholder="Full Name">--%>
                            </div>
                        </div>

                        <div class="col-lg-6">
                            <div class="form-group">
                                 <asp:TextBox runat="server"  ID="TextBox6" CssClass="form-control" placeholder="Address"></asp:TextBox>
                               <%-- <input name="phone" id="phone" type="Number" class="form-control" placeholder="Phone Number">--%>
                            </div>
                        </div>
                    </div>
                    <div class="form-group-2 mb-4">
                        <textarea name="message" id="message" class="form-control" rows="6" placeholder="Your Message"></textarea>
                    </div>


                    <a class="btn btn-main btn-round-full" href="appoinment.aspx" >Make Appoinment <i class="icofont-simple-right ml-2  "></i></a>
                </form>
            </div>
			</div>
		</div>
	</div>
</section>





</asp:Content>

