<?php 
	require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();	
$dropcategory=$txtDesignTital=$txtDecription=$txtPPSF="";
if(isset($_SESSION['member']))
{
	
?>

<div class="general-title bg-color">
  <div class="row">
    <div class="col-sm-12 col-xs-12">
      <h2><?php echo "Add Your".$_REQUEST['page']."" ?></h2>
      <div class="title-devider"> </div>
    </div>
    <div class="col-sm-12 col-xs-12  text-center"> <a href="Index.php?page=<?php echo $_REQUEST['page']; ?>" class="btn btn-danger"><i class="fa fa-arrow-left"></i></a></div>
  </div>
</div>
<!--Data-->
<div class="" style="margin-top:30px;">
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
              <label> Design Image</label>
              <input type="file" name="fileDesign" id="fileDesign" class="form-control" placeholder="Tital">
            </div>
            <div class="form-group">
              <label> Design tital</label>
              <input name="txtDesignTital" value="<?php echo $txtDesignTital; ?>" type="text" id="txtDesignTital" class="form-control" placeholder="Tital">
            </div>
            <div class="form-group">
              <label> Decription</label>
              <textarea name="txtDecription" value="<?php echo $txtDecription; ?>" rows="2" cols="20" id="txtDecription" class="form-control" placeholder="description"></textarea>
            </div>
            <div class="form-group">
              <label> PPSF</label>
              <input name="txtPPSF" type="text" value="<?php echo $txtPPSF; ?>" id="txtPPSF" class="form-control" placeholder="PPSF">
            </div>
          </div>
          <!-- Submit Button -->
          <div class="col-md-12 text-center">
            <button type="submit" name="btnSubmit" class="btn btn-default btn-submit submit">Upload Design</button>
            <?php 
		  if(isset($_POST['btnSubmit']))
		  {
			 $dropcategory = $_POST['dropcategory'];
			 $img = $dbFun->mysql_funX_FileUpload("fileDesign","userupload");
			$txtDesignTital = $_POST['txtDesignTital'];
			 $txtDecription = $_POST['txtDecription'];
			$txtPPSF = $_POST['txtPPSF'];
			  $uid = $_SESSION['uid'];
			  $dt=date("d/M/y");
			  
			 $dbFun->mysql_funX_ExecuteNonQuery("Call design_masterAddUpdate(NULL,$dropcategory,$uid,'$img','$txtDesignTital','$txtDecription','$txtPPSF','$dt',1)");
			   echo "<div class='alert alert-success'>Success Fully Upload Your Design.</div>";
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
