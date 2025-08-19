<%@ Page Title="" Language="C#" MasterPageFile="~/shaurya.master" AutoEventWireup="true" CodeFile="contact.aspx.cs" Inherits="contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="page-title bg-1">
  <div class="overlay"></div>
  <div class="container">
    <div class="row">
      <div class="col-md-12">
        <div class="block text-center">
          <span class="text-white">Contact Us</span>
          <h1 class="text-capitalize mb-5 text-lg">Get in Touch</h1>

          <!-- <ul class="list-inline breadcumb-nav">
            <li class="list-inline-item"><a href="index.html" class="text-white">Home</a></li>
            <li class="list-inline-item"><span class="text-white">/</span></li>
            <li class="list-inline-item"><a href="#" class="text-white-50">Contact Us</a></li>
          </ul> -->
        </div>
      </div>
    </div>
  </div>
</section>
<!-- contact form start -->

<section class="section contact-info pb-0">
  <div class="container">
    <div class="row">
      <div class="col-lg-4 col-md-6">
        <div class="contact-block mb-4 mb-lg-0">
          <i class="icofont-live-support"></i>
          <h5>Call Us</h5>
          7762085432,7352475443, <br /> 7209413680
            <br /><br />
        </div>
      </div>
      <div class="col-lg-4 col-md-6">
        <div class="contact-block mb-4 mb-lg-0">
          <i class="icofont-support-faq"></i>
          <h5>Email Us</h5>
         shoryadbg@gmail.com
            <br /><br /><br />
        </div>
      </div>
      <div class="col-lg-4 col-md-12">
        <div class="contact-block mb-4 mb-lg-0">
          <i class="icofont-location-pin"></i>
          <h5>Location</h5>
       <p> Near WITI Ramnagar (East Pokhar) Baheri Road, Laheriasarai, Darbhanga  </p>                                                
        </div>
      </div>
    </div>
  </div>
</section>

<section class="contact-form-wrap section">
  <div class="container">
    <div class="row justify-content-center">
      <div class="col-lg-6">
        <div class="section-title text-center">
          <h2 class="text-md mb-2">Contact us</h2>
          <div class="divider mx-auto my-4"></div>
          <p class="mb-5"></p>
        </div>
      </div>
    </div>
    <div class="row">
      <div class="col-lg-12 col-md-12 col-sm-12">
        <form id="contact-form" class="contact__form " method="post" action="https://demo.themefisher.com/novena/mail.php">
          <!-- form message -->
          <div class="row">
            <div class="col-12">
              <div class="alert alert-success contact__msg" style="display: none" role="alert">
                Your message was sent successfully.
              </div>
            </div>
          </div>

          <div class="row">
            <div class="col-lg-6">
              <div class="form-group">
                   <asp:TextBox runat="server"  ID="TextBox4" CssClass="form-control" placeholder="Your Name"></asp:TextBox>
<%--                <input name="name" id="name" type="text" class="form-control" placeholder="Your Full Name">--%>
              </div>
            </div>

            <div class="col-lg-6">
              <div class="form-group">
                   <asp:TextBox runat="server"  ID="TextBox1" CssClass="form-control" placeholder="Your Email Address"></asp:TextBox>
                <%--<input name="email" id="email" type="email" class="form-control" placeholder="Your Email Address" required>--%>
              </div>
            </div>
            <div class="col-lg-6">
              <div class="form-group">
                   <asp:TextBox runat="server"  ID="TextBox2" CssClass="form-control" placeholder="Your Topic"></asp:TextBox>
                <%--<input name="subject" id="subject" type="text" class="form-control" placeholder="Your Query Topic" required>--%>
              </div>
            </div>
            <div class="col-lg-6">
              <div class="form-group">
                   <asp:TextBox runat="server"  ID="TextBox3" CssClass="form-control" placeholder="Phone Nuumber"></asp:TextBox>
                <%--<input name="phone" id="phone" type="text" class="form-control" placeholder="Your Phone Number" required>--%>
              </div>
            </div>
          </div>

          <div class="form-group-2 mb-4">
            <textarea name="message" id="message" class="form-control" rows="8" placeholder="Your Message" required></textarea>
          </div>

          <div>
            <input class="btn btn-main btn-round-full" name="submit" type="submit" value="Send Messege"></input>
          </div>
        </form>
      </div>
    </div>
  </div>
</section>


<div class="google-map ">
    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3582.8248672618965!2d85.89749521438786!3d26.104635000693317!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x39edb8e62b03c60f%3A0x6b63811eab92b38e!2sShourya%20Cerebrum%20Hospital!5e0!3m2!1sen!2sin!4v1655902785364!5m2!1sen!2sin" width="1500" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
<%--	<div id="map" data-latitude="40.712776" data-longitude="-74.005974" data-marker="images/marker.png"></div>--%>
</div>
</asp:Content>

