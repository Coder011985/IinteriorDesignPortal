<?php 
$txtUsername = $txtPassword="";

?>

<div class="col-lg-12">
  <div class="general-title bg-color">
    <h2> Login</h2>
    <div class="title-devider"> </div>
  </div>
  <div class="bg-color">
    <div class="container">
      <div class="col-lg-12" id="contact">
        <div id="message"> </div>
        <div id="contactform">
          <fieldset>
            <div class="col-md-6 col-lg-offset-3">
              <div class="form-group">
                <label> Username </label>
                <input name="txtUsername" type="text" id="txtUsername" class="form-control" placeholder="Username" value="<?php echo $txtUsername; ?>" required>
              </div>
              <div class="form-group">
                <label> Password</label>
                <input name="txtPassword" type="password" id="txtPassword" class="form-control" placeholder="Password" value="<?php echo $txtPassword; ?>" required>
              </div>
            </div>
            <!-- Message --> 
            <!-- Submit Button -->
            <div class="col-md-6 col-lg-offset-3 text-center">
              <input type="submit" id="btnLogin" name="btnLogin" class="btn btn-default btn-submit submit" value="Login" />
            </div>
            <!--<div class="col-lg-12 text-center"> <a id="HyperLink1" href="Index.aspx">Forgot Password?</a>-->
          </fieldset>
        </div>
      </div>
    </div>
  </div>
</div>
