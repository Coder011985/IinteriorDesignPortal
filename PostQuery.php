<div class="general-title bg-color">
  <h2> Post Query</h2>
  <div class="title-devider"> </div>
</div>
<?php 
require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();
$dropcategory="";
if(isset($_SESSION['member']))
{

?>

<!--Post Query-->
<div style="margin-top:30px;">
  <div class="container">
    <div class="col-lg-12" id="contact">
      <div id="message"> </div>
      <div id="contactform">
        <fieldset>
          <div id="beforelogin" class="col-md-6 col-lg-offset-3" >
            <div class="form-group">
              <label> Category </label>
              <?php
      $dbFun->mysql_funX_FillDropDownList("dropcategory","category_master","category_name","cat_id",$dropcategory,"Category","form-control");
      ?>
            </div>
            <div class="form-group">
              <label> Subject </label>
              <input name="txtSubject" type="text" id="txtSubject" class="form-control" placeholder="Subject">
            </div>
            <div class="form-group">
              <label> Message</label>
              <textarea name="txtMeassage" rows="2" cols="20" id="txtMeassage" class="form-control" placeholder="Subject"></textarea>
            </div>
          </div>
          <!-- Message --> 
          <!-- Submit Button -->
          <div class="col-md-12 text-center"> 
          <input type="submit" name="lnkLogin" class="btn btn-default btn-submit submit" value="Post Query"/>
          
          <?php 
		  if(isset($_POST['lnkLogin']))
		  {
			  $dropcategory = $_POST['dropcategory'];
			  $txtSubject = $_POST['txtSubject'];
			  $txtMeassage  = $_POST['txtMeassage'];
			  $uid = $_SESSION['uid'];
			  $dt = date("d/M/y");
			  $dbFun->mysql_funX_ExecuteNonQuery("Call query_masterAddUpdate(NULL,$uid,$dropcategory,'$txtSubject','$txtMeassage','$dt')");
			  echo "<div class='alert alert-success'>Your Query is Succees Fully Post.</div>";
		  }
		  ?>
          
           </div>
        </fieldset>
      </div>
    </div>
  </div>
</div>
<?php 
}
?>