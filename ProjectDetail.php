<div class="general-title bg-color">
  <h2> Project Detail</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<div class="container">
  <div class="row" id="accordation" style="padding-top:30px;"> 
    <!--In Repeater-->
    <div class="col-sm-6 col-md-4 project-item">
      <div class="thumbnail projects-thumbnail"> <img id="imgProducts" height="160px" src="<%# Eval("logo") %>"
                                    alt="<%#Eval("projtitle") %>" /> </div>
      <div class="project-inner-caption"> 
        <!-- Title -->
        
        <div class="project-title">
          <h5> <b>Tender By:</b> <%#Eval("ctitle") %> </h5>
        </div>
        <div class="project-title">
          <h4> <%#Eval("projtitle") %> </h4>
        </div>
        <!-- City and Date -->
        <p> <b>Duration:</b> <i class="fa fa-globe"></i>&nbsp; <%#Eval("duration")%></p>
        <p> <b>Budget:</b> <i class=" fa fa-rupee"></i>&nbsp;<%#Eval("budgect")%></p>
        <p> <b>Attachment:</b> <i class="fa fa-image"></i> <a ID="HyperLink1" runat="server" NavigateUrl='<%#Eval("attachment") %>'>Click to Download</a> </p>
        <p> <b>StartDate:</b> <i class="fa fa-globe"></i>&nbsp; <%#Eval("tstartdt")%></p>
        <p> <b>LastDate:</b> <i class="fa fa-calendar"></i>&nbsp; <%#Eval("tlastdt")%></p>
        <p> <b>Status:</b> <i class="fa fa-check-circle"></i> <%#Eval("status")%></p>
        <p> 
      </div>
    </div>
    <div class="col-sm-6 col-md-8">
      <p>Hello This project to Hier Interiror Designer.</p>
    </div>
  </div>
</div>

<!--Bid Master-->
<div id="bid" style="margin-top:100px;">
  <div class="general-title bg-color">
    <h2> Bid Master</h2>
    <div class="title-devider"> </div>
  </div>
  <div class="bg-color">
    <div class="container">
      <div class="col-sm-6 col-sm-offset-3" id="contact">
        <div id="contactform">
          <div class="form-group">
            <label> Bid amount </label>
            <input id="txtamount" type="text" placeholder="bidamount" css="form-control"/>
          </div>
        </div>
      </div>
      <div class="col-sm-6 col-sm-offset-3 text-center">
        <button id="lnkLogin" class="btn btn-default btn-submit submit">Addbid</button>
       
      </div>
      <div id="message"> </div>
    </div>
  </div>
  <div class="container">
  	
  </div>
</div>
