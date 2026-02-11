<div class="general-title bg-color">
  <h2> Account Information</h2>
  <div class="title-devider"> </div>
</div>
<!--Form data-->
<?php 
$caid=$txtOwnerName=$txttitle=$txtabout=$txtwebsite=$fileLogo=$txtpan=$txtpaypal="";
require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();
if(isset($_POST['btnSubmit']))
{
	$txtOwnerName=$_POST['txtOwnerName'];
	$txttitle=$_POST['txttitle'];
	$txtabout=$_POST['txtabout'];
	$txtwebsite=$_POST['txtwebsite'];
	if(isset($_POST['fileLogo']))
	{
		$fileLogo=$dbFun->mysql_funX_FileUpload("fileLogo","userupload");
	}
	
	$txtpan=$_POST['txtpan'];
	$txtpaypal=$_POST['txtpaypal'];
	$uid = $_SESSION['uid'];
	$dt= date("d/M/y");
	
	$result = $dbFun->mysql_funX_GetDataSet("Select * from client_acc_detail where user_id=$uid");
	if(mysql_fetch_row($result) > 0)
	{
		foreach($result as $data)
		{
			$caid = $data['cad_id'];
			$fileLogo = $data['c_logo'];
		}
	}
	else
	{
		$caid=NULL;
	}
	$dbFun->mysql_funX_ExecuteNonQuery("Call client_acc_detailAddUpdate($caid,$uid,'$txtOwnerName','$txttitle','$txtabout','$txtwebsite','$fileLogo','$txtpan','$txtpaypal','$dt')");
}

if(isset($_SESSION['clint']))
{
	
	$uid = $_SESSION['uid'];
	$result = $dbFun->mysql_funX_ExecuteReader("Select * from client_acc_detail where user_id=$uid");
	if($result == 1)
	{

		$result1 = $dbFun->mysql_funX_GetDataSet("Select * from client_acc_detail where user_id=$uid");
		foreach($result1 as $data1)
			{
				$fileLogo = $data1['c_logo'];
				$txtOwnerName=$data1['c_name'];
				$txttitle=$data1['c_titel'];
				$txtabout=$data1['c_about'];
				$txtwebsite=$data1['c_website'];
				$txtpan=$data1['c_panno'];
				$txtpaypal=$data1['c_paypal_acc'];
			}
	}
	
?>
<div class="container" style="margin-top:30px;">
  <div class="row">
    <div class="col-md-6 col-md-offset-3">
      <div class="form-group">
        <label> Owner Name </label>
        <input name="txtOwnerName" value="<?php echo $txtOwnerName; ?>" type="text" required id="txtOwnerName" class="form-control" placeholder="Enter Owner Name">
      </div>
      <div class="form-group">
        <label> Company Name </label>
        <input name="txttitle" type="text" value="<?php echo $txttitle; ?>" required id="txttitle" class="form-control" placeholder="Enter Company Name">
      </div>
      <div class="form-group">
        <label> Company About </label>
        <textarea name="txtabout"  required rows="2" cols="20" id="txtabout" class="form-control" placeholder="Enter About" style="height:120px;">
         <?php echo $txtabout; ?>
          
          </textarea>
      </div>
      <div class="form-group">
        <label> Company Website </label>
        <input name="txtwebsite"  value="<?php echo $txtwebsite; ?>" required type="text" id="txtwebsite" class="form-control" placeholder="Enter Website">
      </div>
      <div class="form-group">
        <label> Company Logo </label>
        <input type="file" name="fileLogo" required id="fileLogo" class="form-control">
          <img id="img1" src="<?php echo $fileLogo; ?>" style="height:100px;width:120px;">
      </div>
      <div class="form-group">
        <label> Pan Number </label>
        <input name="txtpan" value="<?php echo $txtpan; ?>" type="text" required id="txtpan" class="form-control" placeholder="Enter Pan Number">
      </div>
      <div class="form-group">
        <label> Paypal Account </label>
        <input name="txtpaypal" value="<?php echo $txtpaypal; ?>" type="text" required id="txtpaypal" class="form-control" placeholder="Enter Pay Pal Account">
      </div>
    </div>
    <div class="col-lg-6 col-lg-offset-3 text-center">
      <input type="submit" name="btnSubmit" value="Click to Update Account Information" id="btnSubmit" class="btn btn-default">
    </div>
  </div>
</div>
<?php 
}
?>
