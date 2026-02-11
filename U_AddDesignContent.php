<div class="general-title bg-color">
  <div class="row">
    <div class="col-sm-12 col-xs-12">
      <h2>Design Content Master</h2>
      <div class="title-devider"> </div>
    </div>
    <div class="col-sm-12 col-xs-12  text-center"> <a href="Index.php?page=<?php echo $_REQUEST['page']; ?>" class="btn btn-danger"><i class="fa fa-arrow-left"></i></a></div>
  </div>
</div>
<?php 
$dropDesignTital ="";
?>
<!--Design Data-->
<div class="" style="margin-top:30px;">
  <div class="container">
    <div class="col-lg-12" id="contact">
      <div id="message"> </div>
      <div id="contactform">
        <fieldset>
          <div id="ContentPages_beforelogin" class="col-md-6 col-lg-offset-3">
            <div class="form-group">
              <label> Design Tital </label>
               <?php
      $dbFun->mysql_funX_FillDropDownList("dropDesignTital","design_master","title","deg_id",$dropDesignTital,"Design Tital","form-control");
      ?>
            </div>
            <div class="form-group">
              <label> Image</label>
              <input type="file" name="fileimg" id="fileimg" class="form-control">
            </div>
           
            <div class="form-group">
              <label> Caption</label>
              <textarea name="txtdes" rows="2" cols="20" id="txtdes" class="form-control" placeholder="Caption"></textarea>
            </div>
          </div>
          <div class="col-md-12 text-center"> 
          		<input type="submit" name="btnSubmit"  value="Submit" class="btn btn-default btn-submit submit" />
                <?php 
					if(isset($_POST['btnSubmit']))
					{
						$dropDesignTital = $_POST['dropDesignTital'];
						$img = $dbFun->mysql_funX_FileUpload("fileimg","userupload");
						$txtdes = $_POST['txtdes'];
						
						$dbFun->mysql_funX_ExecuteNonQuery("Call design_content_masterAddUpdate(NULL,$dropDesignTital,'$img','$txtdes',1)");
						echo "<div class='alert alert-success'>Your Design Content is Succesfully Store.</div>";
					}
				?>
           </div>
        </fieldset>
      </div>
    </div>
  </div>
</div>
