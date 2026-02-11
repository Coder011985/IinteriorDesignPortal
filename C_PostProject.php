<div class="general-title bg-color">
  <div class="row">
    <div class="col-sm-12 col-xs-12">
      <h2>Post Project</h2>
      <div class="title-devider"> </div>
    </div>
    <div class="col-sm-12 col-xs-12  text-center"> <a href="Index.php?page=<?php echo $_REQUEST['page']; ?>" class="btn btn-danger"><i class="fa fa-arrow-left"></i></a></div>
  </div>
</div>
<!--Post project-->
<?php 
if(isset($_SESSION['clint']))
{
?>
<div class="" style="margin-top:30px;">
  <div class="container">
    <div class="col-lg-12" id="contact">
      <div id="message"> </div>
      <div id="contactform">
        <fieldset>
          <div id="beforelogin" class="col-md-6 col-lg-offset-3" >
            <div class="form-horizontal">
              <div class="form-group">
                <label class="control-label col-lg-3"> Project Title </label>
                <div class="col-lg-9">
                  <input name="txtTitle" required="required" type="text" id="txtTitle" class="form-control" placeholder="Project Title">
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> Budget </label>
                <div class="col-lg-9">
                  <input name="txtbudget" type="number" required="required" id="txtbudget" class="form-control" placeholder="Budget IN Rupees">
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> Project Description </label>
                <div class="col-lg-9">
                  <textarea name="txtdes" required="required" type="text" id="txtdes" class="form-control" placeholder=" Project Description"></textarea>
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> Attachment </label>
                <div class="col-lg-9">
                  <input type="file" name="fileAtt" id="fileAtt" class="form-control">
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> Duration </label>
                <div class="col-lg-9">
                  <input name="txtDuration" required="required" type="number" id="txtDuration" class="form-control" placeholder="IN Month">
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> Start Date Tender </label>
                <div class="col-lg-9">
                  <input name="txtStartDT" required="required" type="date" id="txtStartDT" class="form-control" placeholder=" Start Date Tender">
                </div>
              </div>
              <div class="form-group">
                <label class="control-label col-lg-3"> End Date Tender </label>
                <div class="col-lg-9">
                  <input name="txtEndDT" required="required" type="date" id="ContentPages_txtlten" class="form-control" placeholder=" End Date Tender">
                </div>
              </div>
              
             
              
            </div>
          </div>
          <!-- Submit Button -->
          
          <div class="col-lg-6 col-lg-offset-3 text-center"> 
          <input type="submit" name="btnSubmit" value="Post" id="btnSubmit" />
          <?php 
		  if(isset($_POST['btnSubmit']))
		  {
			  $txtTitle = strtoupper($_POST['txtTitle']);
			  $txtbudget = $_POST['txtbudget'];
			  $txtdes = $_POST['txtdes'];
			  $fileAtt = $dbFun->mysql_funX_FileUpload("fileAtt","userupload");
			  $txtDuration = $_POST['txtDuration'];
			  $txtStartDT = $_POST['txtStartDT'];
			  $txtEndDT = $_POST['txtEndDT'];
			  $uid= $_SESSION['uid'];
			  $dt=date("d/M/y");
			  
			  $dbFun->mysql_funX_ExecuteNonQuery("Call post_project_masterAddUpdate(NULL,$uid,'$txtTitle','$txtbudget','$txtdes','$fileAtt','$txtDuration','$txtStartDT','$txtEndDT',1,'$dt')");
			  echo "<div class='alert alert-success'>Your Project is Succesfully Uploaded.</div>";
			  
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
