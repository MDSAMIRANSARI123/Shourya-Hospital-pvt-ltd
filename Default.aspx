<%@ Page Title="" Language="C#" MasterPageFile="~/shaurya.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        * {
 	padding: 0;
 	margin: 0;
 	box-sizing: border-box;
 }
 .box {
 	display: flex;
 	align-items: flex-start;
 	background: #fff;
 	height: 100vh;
 	overflow: hidden;
 	position: relative;
 }
 .box .single-box img {
 	position: absolute;
 	min-width: 100%;
 	min-height: 100%;
 	height: auto;
 	background: #000;
 	-webkit-backface-visibility: hidden;
 	backface-visibility: hidden;
 	opacity: 0;
 	transform: scale(1.5) rotate(15deg);
 	-webkit-animation: animate 32s infinite;
 	animation: animate 32s infinite;
 }
 .box .single-box:nth-child(3) img {
 	-webkit-animation-delay: 8s;
 	animation-delay: 8s;
 }
 .box .single-box:nth-child(2) img {
 	-webkit-animation-delay: 16s;
 	animation-delay: 16s;
 }
 .box .single-box:nth-child(1) img {
 	-webkit-animation-delay: 24s;
 	animation-delay: 24s;
 }
 @keyframes animate {
 	25% {
 		opacity: 1;
 		transform: scale(1) rotate(0);
 	}
 	40% {
 		opacity: 0;
 	}
 }

   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <div class="wrapper box">
<div class="single-box"><img alt="Shourya hospital" src="images/slider/slider-new.jpg"  class="img-responsive" /></div>
<div class="single-box"><img alt="best hospital in darbhanga" src="images/slider/21.jpeg" class="img-responsive" /></div>

<div class="single-box"><img alt="child care hospital in laheriasarai" src="images/slider/slider4.png"  class="img-responsive" /></div>
<div class="single-box"><img alt="emergency hospital in laheriasarai" src="images/slider/22.jpeg" class="img-responsive" /></div>
<div class="single-box"><img alt="24 X & hospital in laheriasarai" src="images/slider/aboutus.jpeg" class="img-responsive" /></div>
	</div>
<%--    <section class="banner">
	<div class="container">
		<div class="row">
			<div class="col-lg-6 col-md-12 col-xl-7">
				<div class="block">
					<div class="divider mb-3"></div>
					<span class="text-uppercase text-sm letter-spacing ">Total Health care solution</span>
					<h1 class="mb-3 mt-3">Shourya Cerebrum Hospital Pvt.Ltd.</h1>
					
					<p class="mb-4 pr-5"> Shourya Hospital in Darbhanga HO, Darbhanga has a well-equipped clinic with all the modern equipment.</p>
					<div class="btn-container ">
						<a href="appoinment.aspx" target="_blank" class="btn btn-main-2 btn-icon btn-round-full">Make appoinment <i class="icofont-simple-right ml-2  "></i></a>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>--%>

<section class="features">
	<div class="container">
		<div class="row">
			<div class="col-lg-12">
				<div class="feature-block d-lg-flex">
					<div class="feature-item mb-5 mb-lg-0">
						<div class="feature-icon mb-4">
							<i class="icofont-surgeon-alt"></i>
						</div>
						<span>24 Hours Service</span>
						<h4 class="mb-3">Online Appoinment</h4>
						<p class="mb-4">Get All time support for emergency.We have introduced the principle of family medicine.</p>
						<a href="appoinment.aspx" class="btn btn-main btn-round-full">Make a appoinment</a>
					</div>
				
					<div class="feature-item mb-5 mb-lg-0">
						<div class="feature-icon mb-4">
							<i class="icofont-ui-clock"></i>
						</div>
						<span>Timing Schedule</span>
						<h4 class="mb-3">Working Hours</h4>
						<ul class="w-hours list-unstyled">
							<li class="d-flex justify-content-between">Mon - Sun <span>24 hrs</span></li>
							<%--<li class="d-flex justify-content-between">Thu - Fri : <span>9:00 - 17:00</span></li>
							<li class="d-flex justify-content-between">Sat - sun : <span>10:00 - 17:00</span></li>--%>
						</ul>
					</div>
				
					<div class="feature-item mb-5 mb-lg-0">
						<div class="feature-icon mb-4">
							<i class="icofont-support"></i>
						</div>
						<span>Emergency Cases</span>
						<h4 class="mb-3">7762085432</h4>
						<p style="text-align:justify">Get All time support for emergency.We have introduced the principle of family medicine.Get Conneted with us for any urgency .</p>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
    <br /><br /><br />
 <div class="accordion-wrapper section-space--pb_100">
        <div class="container">
            <div class="row ">
                <div class="col-lg-6 ">

                    <span style="color:#000; font: weight 600px; " font-size:94px; ">
                        <div class="desc pr- md-pr-0 ">
                            <div class="slide-down ">
                            <p   style="font-size:17px; font-weight:600 ">
                                <p style="text-align:justify ">
                                                        Shourya Hospital in Darbhanga HO, Darbhanga is known for offering excellent patient care. The clinic is located centrally in Darbhanga HO, a prominent locality in the city. It stands close to Near Pandasarai Gumti which not only makes it convenient for people from the vicinity to consult the doctor but also for those from other neighbourhoods to seek medical guidance. There is no dearth of public modes of transport to reach the clinic from all major areas of the city.

                            </p>
                            </p>
                        </div>
                        </div>
                    </span>
                    <br />
                    <Center>
                        <div class="btn-part ">
                            <a class="btn btn-main-2 btn-round-full btn-icon" href="aboutus.aspx ">Read More</a>
                        </div>

                    </Center>

                </div>
                <br>
                 <div class="col-lg-6 ">
                    <img src="images/about/aboutus.jpeg " alt="logo " class="img-fluid " />
                    <!-- Start single-popup-wrap -->
                    <!-- <img src="assets/images/gallery/website%20design.png " class="img-fluid " /> -->
                    <!-- End single-popup-wrap -->
                </div>
            </div>
        </div>
    </div>
    <br /><br /><br />
<section class="cta-section ">
	<div class="container">
		<div class="cta position-relative">
			<div class="row">
				<div class="col-lg-3 col-md-6 col-sm-6">
					<div class="counter-stat">
						<i class="icofont-doctor"></i>
						<span class="h3 counter" data-count="15000">0</span>K
						<p>Happy People</p>
					</div>
				</div>
				<div class="col-lg-3 col-md-6 col-sm-6">
					<div class="counter-stat">
						<i class="icofont-flag"></i>
						<span class="h3 counter" data-count="10000">0</span>K
						<p>Surgery Completed</p>
					</div>
				</div>
				
				<div class="col-lg-3 col-md-6 col-sm-6">
					<div class="counter-stat">
						<i class="icofont-badge"></i>
						<span class="h3 counter" data-count="12">0</span>
						<p>Expert Doctors</p>
					</div>
				</div>
				<div class="col-lg-3 col-md-6 col-sm-6">
					<div class="counter-stat">
						<i class="icofont-globe"></i>
						<span class="h3 counter" data-count="40">0</span>
						<p>Staff</p>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
<section class="section service gray-bg">
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-7 text-center">
				<div class="section-title">
					<h2>Award winning patient care</h2>
					<div class="divider mx-auto my-4"></div>
<%--					<p>Lets know moreel necessitatibus dolor asperiores illum possimus sint voluptates incidunt molestias nostrum laudantium. Maiores porro cumque quaerat.</p>--%>
				</div>
			</div>
		</div>

		<div class="row">
			<div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-surgeon text-lg"></i>
						<h4 class="mt-3 mb-3">Surgery</h4>
					</div>

					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>

			<div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-icu text-lg"></i>
						<h4 class="mt-3 mb-3">NICU</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
			
			<div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-xray text-lg"></i>
						<h4 class="mt-3 mb-3">Utrasonography</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>


			

			<div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-bone text-lg"></i>
						<h4 class="mt-3 mb-3">Orthopaedic</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
			
			<div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-baby text-lg"></i>
						<h4 class="mt-3 mb-3">Gynaecology</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
            <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-xray text-lg"></i>
						<h4 class="mt-3 mb-3">Citi Scan</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
            <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-eco-energy text-lg"></i>
						<h4 class="mt-3 mb-3">ECG</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
              <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-laboratory text-lg"></i>
						<h4 class="mt-3 mb-3">Laboratory </h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
            <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-medicine text-lg"></i>
						<h4 class="mt-3 mb-3">Critical Medicine</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
            <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-lungs text-lg"></i>
						<h4 class="mt-3 mb-3">Lungs Diseases</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
              <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-heart text-lg"></i>
						<h4 class="mt-3 mb-3">Heart Diseases</h4>
					</div>
					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>

           

            <div class="col-lg-3 col-md-6 col-sm-6">
				<div class="service-item mb-4">
					<div class="icon d-flex align-items-center">
						<i class="icofont-surgeon text-lg"></i>
						<h4 class="mt-3 mb-3">Laproscopy Surgery</h4>
					</div>

					<div class="content">
						<p class="mb-4"></p>
					</div>
				</div>
			</div>
		</div>
	</div>
</section>
<section class="section appoinment">
	<div class="container">
		<div class="row align-items-center">
			<div class="col-lg-6 col-md-2">
				<div class="appoinment-content">
					<%--<img src="images/about/12.jpeg" alt="" class="img-fluid" />--%>
                    <img src="images/clinic/t6.png" alt="shourya hospital" class="img-responsive" />
       
				</div>
			</div>
			<div class="col-lg-6 col-md-10">
				<div class="appoinment-wrap mt-5 mt-lg-0">
					<h2 class="mb-2 title-color">Book appoinment</h2>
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
                                 <asp:TextBox runat="server"  ID="TextBox3" CssClass="form-control" placeholder="Name"></asp:TextBox>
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
                                 <asp:TextBox runat="server"  ID="TextBox2" CssClass="form-control" placeholder="DD/MM/YYYY"></asp:TextBox>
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
                                 <asp:TextBox runat="server"  ID="TextBox5" CssClass="form-control" placeholder="Mobile Number"></asp:TextBox>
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

<%--<section class="section testimonial-2 gray-bg">
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-7">
				<div class="section-title text-center">
					<h2>We served over 5000+ Patients</h2>
					<div class="divider mx-auto my-4"></div>
					<p>Lets know moreel necessitatibus dolor asperiores illum possimus sint voluptates incidunt molestias nostrum laudantium. Maiores porro cumque quaerat.</p>
				</div>
			</div>
		</div>
	</div>

	<div class="container">
		<div class="row align-items-center">
			<div class="col-lg-12 testimonial-wrap-2">
				<div class="testimonial-block style-2  gray-bg">
					<i class="icofont-quote-right"></i>

					<div class="testimonial-thumb">
						<img src="images/team/test-thumb1.jpg" alt="" class="img-fluid">
					</div>

					<div class="client-info ">
						<h4>Amazing service!</h4>
						<span>John Partho</span>
						<p>
							They provide great service facilty consectetur adipisicing elit. Itaque rem, praesentium, iure, ipsum magnam deleniti a vel eos adipisci suscipit fugit placeat.
						</p>
					</div>
				</div>

				<div class="testimonial-block style-2  gray-bg">
					<div class="testimonial-thumb">
						<img src="images/team/test-thumb2.jpg" alt="" class="img-fluid">
					</div>

					<div class="client-info">
						<h4>Expert doctors!</h4>
						<span>Mullar Sarth</span>
						<p>
							They provide great service facilty consectetur adipisicing elit. Itaque rem, praesentium, iure, ipsum magnam deleniti a vel eos adipisci suscipit fugit placeat.
						</p>
					</div>
					
					<i class="icofont-quote-right"></i>
				</div>

				<div class="testimonial-block style-2  gray-bg">
					<div class="testimonial-thumb">
						<img src="images/team/test-thumb3.jpg" alt="" class="img-fluid">
					</div>

					<div class="client-info">
						<h4>Good Support!</h4>
						<span>Kolis Mullar</span>
						<p>
							They provide great service facilty consectetur adipisicing elit. Itaque rem, praesentium, iure, ipsum magnam deleniti a vel eos adipisci suscipit fugit placeat.
						</p>
					</div>
					
					<i class="icofont-quote-right"></i>
				</div>

				<div class="testimonial-block style-2  gray-bg">
					<div class="testimonial-thumb">
						<img src="images/team/test-thumb4.jpg" alt="" class="img-fluid">
					</div>

					<div class="client-info">
						<h4>Nice Environment!</h4>
						<span>Partho Sarothi</span>
						<p class="mt-4">
							They provide great service facilty consectetur adipisicing elit. Itaque rem, praesentium, iure, ipsum magnam deleniti a vel eos adipisci suscipit fugit placeat.
						</p>
					</div>
					<i class="icofont-quote-right"></i>
				</div>

				<div class="testimonial-block style-2  gray-bg">
					<div class="testimonial-thumb">
						<img src="images/team/test-thumb1.jpg" alt="" class="img-fluid">
					</div>

					<div class="client-info">
						<h4>Modern Service!</h4>
						<span>Kolis Mullar</span>
						<p>
							They provide great service facilty consectetur adipisicing elit. Itaque rem, praesentium, iure, ipsum magnam deleniti a vel eos adipisci suscipit fugit placeat.
						</p>
					</div>
					<i class="icofont-quote-right"></i>
				</div>
			</div>
		</div>
	</div>
</section>
<section class="section clients">
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-lg-7">
				<div class="section-title text-center">
					<h2>Partners who support us</h2>
					<div class="divider mx-auto my-4"></div>
					<p>Lets know moreel necessitatibus dolor asperiores illum possimus sint voluptates incidunt molestias nostrum laudantium. Maiores porro cumque quaerat.</p>
				</div>
			</div>
		</div>
	</div>

	<div class="container">
		<div class="row clients-logo">
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/1.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/2.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/3.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/4.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/5.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/6.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/3.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/4.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/5.png" alt="" class="img-fluid">
				</div>
			</div>
			<div class="col-lg-2">
				<div class="client-thumb">
					<img src="images/about/6.png" alt="" class="img-fluid">
				</div>
			</div>
		</div>
	</div>
</section>--%>
</asp:Content>

