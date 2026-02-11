<div class="general-title bg-color">
  <h2> Job Details</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<?php 
 require_once('master/DBFunctions.php'); 
	 $dbFun = new DBFunctiion();
	 
	 if(isset($_REQUEST['id']))
	 {
		 $res = $dbFun->mysql_funX_GetDataSet("Select * from carrier_master where id_carrier='".$_REQUEST['id']."'");
		 foreach($res as $data)
		 {
		
?>
<div class="container site-wrapper">
  <div class="row">
    <div class="thumbnail blog-inner"> 
      <!-- Image -->
      <div class="caption"> 
        <!-- Title -->
        <div class="blog-title">
          <h3> <span id="ContentPages_Label1"><?php echo $data['job_titel']; ?></span></h3>
        </div>
        <!-- Date, Comments, Views -->
        <div class="blog-meta"> <span><i class="fa fa-calendar"></i>&nbsp;<span><?php echo $data['dt']; ?></span></span> <span><i class="fa fa-user"></i>&nbsp;<span id=""><?php echo $data['position']; ?></span></span> <span><i class="fa fa-briefcase"></i> <span id=""><?php echo $data['exprience']; ?></span> </span>
        <span><i class="fa fa-users"></i> <span id=""><?php echo $data['vacancy']; ?></span> </span>
        
         </div>
        <!-- Post Description -->
        <div class="blog-post-details">
          <p> <span id=""><?php echo $data['discription']; ?></span></p>
        </div>
      </div>
    </div>
  </div>
</div>
<?php 
		 }
	 }
?>
<!--Apply Job-->
<?php 
if(isset($_SESSION['user']))
{

?>
<div id="applyJob">
<div class="general-title bg-color">
  <h2> Apply For Job</h2>
  <div class="title-devider"> </div>
</div>
<div class="container">
  <div class="panel panel-default bg-color" style="margin-top: 30px;">
    <div class="panel-body">
      <div class="container-fluid">
        <div id="contact" class="row">
          <div class="col-md-12">
            <div class="form-group">
              <label> Resume Upload </label>
              <input type="file" class="form-control" name="file1" id="file1" />
            </div>
          </div>
          <div class="col-lg-12 text-center">
            <input type="submit" name="btnSubmit" value="Submit" class="btn btn-danger submit" />
            <?php 
			
			if(isset($_POST['btnSubmit']))
			{
				$img = $dbFun->mysql_funX_FileUpload("file1","resume");
				$id = $_SESSION['uid'];
				$dt = date('d/M/y');
				$dbFun->mysql_funX_ExecuteNonQuery("Call carrier_job_application_masterAddUpdate(NULL,$id,'$img','1','$dt')");
				echo "<div class='alert alert-success'>Successfully Submit Your Resume.</div>";
			}
			
			?>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
</div>
<?php 

}
?>