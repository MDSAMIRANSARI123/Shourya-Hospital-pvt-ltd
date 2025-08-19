<%@ Page Title="" Language="C#" MasterPageFile="~/shaurya.master" AutoEventWireup="true" CodeFile="video.aspx.cs" Inherits="video" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <section class="page-title bg-1">
  <div class="overlay"></div>
  <div class="container">
    <div class="row">
      <div class="col-md-12">
        <div class="block text-center">
         <%-- <span class="text-white">About Us</span>--%>
          <h1 class="text-capitalize mb-5 text-lg">Video</h1>

          <!-- <ul class="list-inline breadcumb-nav">
            <li class="list-inline-item"><a href="index.html" class="text-white">Home</a></li>
            <li class="list-inline-item"><span class="text-white">/</span></li>
            <li class="list-inline-item"><a href="#" class="text-white-50">About Us</a></li>
          </ul> -->
        </div>
      </div>
    </div>
  </div>
</section>
    <br /><br />
     <div class="row">
               <div class="container">
    <div class="story-block-two">
				<div class="inner-box">
					<div class="clearfix">
						<!-- Image Column -->
						<div class="image-column col-lg-6 col-md-12 col-sm-12">
							<div class="inner-column wow fadeInLeft" data-wow-delay="0ms" data-wow-duration="1500ms">
								<div class="image">
<%--<iframe width="100%" height="320"
src="video/WhatsApp%20Video%202022-07-09%20at%201.05.36%20PM.mp4">
</iframe>--%><video src="images/about/WhatsApp%20Video%202022-07-08%20at%2011.01.47%20AM.mp4" controls="controls" />
                                   
								</div>
							</div>
						</div>

						
						<!-- Content Column -->
						<div class="content-column col-lg-6 col-md-12 col-sm-12">
							<!-- Sec Title -->
							
							<div class="inner-column wow fadeInRight mt-150" data-wow-delay="0ms" data-wow-duration="1500ms" style="margin-left: -10px;">
								<div class="text">
								
									
								</div>
							</div>
						</div>
						
					</div>
				</div>
			</div>
                   </div></div>       
    <br /><br /><br /><br />
</asp:Content>

