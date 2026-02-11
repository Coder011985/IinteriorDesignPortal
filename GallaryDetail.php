<?php 

$designerid="";
if(isset($_REQUEST['id']))
{
	$result = $dbFun->mysql_funX_GetDataSet("Select dm.d_image,dm.discription,dm.dt,dm.ppsf,dm.title,rm.user_id,rm.fname,rm.lname from design_master as dm Inner Join registration_master as rm ON dm.user_id = rm.user_id where deg_id='".$_REQUEST['id']."'");
	  foreach($result as $data)
	  {
		 $designerid = $data['user_id'];
?>
<div class="general-title bg-color">
  <h2> <span id="ContentPages_lblProductTitel1"><?php echo $data['title']; ?></span> </h2>
  <div class="title-devider"> </div>
</div>
<!--Gallary Detail-->

<div class="container" id="product-detail" style="margin-top: 30px;">
  <div class="row">
    <div class="col-lg-12 col-md-12 col-sm-12 col-xs-12">
      <div class="thumbnail blog-inner">
      <?php 
	  
	  ?> 
        <!-- Image --> 
        <a href="#">
        <?php 
		if(isset($_REQUEST['dcid']))
		{
		$res= $dbFun->mysql_funX_GetDataSet("Select * from design_content_master where dc_id='".$_REQUEST['dcid']."'");
			foreach($res as $data1)
			{
		?>
         <img id="ContentPages_imgBig" src="<?php echo $data1['image']; ?>" style="height: 350px;"> 
         
		 <?php 
		 
		
			}		
		}
		else
		{
		 
		 ?>
           <img id="ContentPages_imgBig" src="<?php echo $data['d_image']; ?>" style="height: 350px;"> 
         <?php 
		 
		}
		 ?>
         </a>
        <div class="row" id="project-gallary"> 
          <!-- Project Item (image,link and description for your project) -->
          <?php 
		  $templet = "
		  <div class='col-sm-6 col-md-3'>
            <div class='project-inner'> <a href='index.php?page=GallaryDetail&id=".$_REQUEST['id']."&dcid={dc_id}'> 
				<img src='{image}'>
              <div class='project-caption'> 
                <div class='project-details'>
                  <p> <i class='fa fa-plus fa-lg'></i> </p>
                  <h3> {caption}</h3>
                </div>
              </div>
              </a> </div>
          </div>
		  
		  ";
		  echo $dbFun->mysql_funX_Repeter("Select * from design_content_master where deg_id='".$_REQUEST['id']."'",$templet);
		  ?>
          
          
        </div>
        <div class="caption"> 
          <!-- Title -->
          <div class="blog-inner-title"> <a href="#">
            <h3> <span><?php echo $data['title']; ?></span> </h3>
            </a> </div>
          <!-- Date -->
          <div class="blog-meta"> <span><i class="fa fa-calendar"></i><a href="#">&nbsp; <span><?php echo $data['dt']; ?></span></a></span> <span><i class="fa fa-user"></i><a href="#">&nbsp; <span><?php echo $data['fname']." ".$data['lname']; ?></span> </a></span><span><i class="fa fa-rupee"></i>&nbsp; <span><?php echo $data['ppsf']; ?></span> </span> </div>
          <!-- Description -->
          <p> <span><?php echo $data['discription']; ?></span> </p>
        </div>
      </div>
      <?php 
	  }
	  ?>
      <div class="left-comment padding-bottom">
        <div class="comments-form"> 
          <!-- Name -->
         
          <!-- Contact No -->
          <div class="email-blog">
            <input name="txtContactNo" required="required" type="text" value="" id="txtContactNo" class="form-control" placeholder="Contact No">
          </div>
          <!-- Message -->
          <div class="message-blog">
            <textarea name="txtMessage" id="txtMessage" class="form-control" required="required" placeholder="Message" rows="7">I am intrested in your design and  i like your work please contact me....</textarea>
          </div>
          <div class="email-blog">
            <input id="chkSendDesign" type="checkbox" name="chkSendDesign">
            <label for="chkSendDesign">Send me Design Detail and Contact Information by email and SMS </label>
            <br>
            <br>
            <input id="chkSendAlert" type="checkbox" name="chkSendAlert">
            <label  for="chkSendAlert">Send Alert when similar design are posted </label>
          </div>
          
          <!-- Button -->
          <div class="button-blog text-center">
            <input type="submit" name="btnSubmit" value="Click to Submit" class="btn black-btn">
            <?php 
			if(isset($_POST['btnSubmit']))
			{
				$uid = $_SESSION['uid'];
				$did = $_REQUEST['id'];
				$txtContactNo = $_POST['txtContactNo'];
				$txtMessage =$_POST['txtMessage'];
				if(isset($_POST['chkSendDesign']))
				{
					$chkSendDesign = "Yes";
				}
				else
				{
					$chkSendDesign = "No";
				}
				if(isset($_POST['chkSendAlert']))
				{
					$chkSendAlert = "Yes";
				}
				else
				{
					$chkSendAlert = "No";
				}
				$dt = date("d/M/y");
				$dbFun->mysql_funX_ExecuteNonQuery("Call design_contact_masterAddUpdate(NULL,$designerid,$uid,$did,'$txtContactNo','$chkSendDesign','$chkSendAlert','$txtMessage','$dt')");
			echo "<div class='alert alert-success'>Success Fully Send Your Contact Detail.</div>";
			}
			
			?>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<?php 
}
?>