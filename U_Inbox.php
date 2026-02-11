<div class="general-title bg-color">
  <h2> Inbox</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<?php 


?>
<div class="container" style="margin-top:30px;">
  <table class="table table-bordered table-hover">
    <tr>
      <th scope="col">From</th>
      <th scope="col">Design Title</th>
      <th scope="col">Contact Number</th>
      <th scope="col">Email</th>
      <th scope="col">Send Mail</th>
      <th scope="col">Alert new design</th>
      <th scope="col">Detail conform</th>
      <th scope="col">message</th>
      <th scope="col">Date</th>
    </tr>
    <?php 
	$templet = "
	 <tr>
      <td><span>{fname} {lname}</span></td>
      <td><span>{title}</span></td>
      <td><span>{contact_no}</span></td>
      <td><span>{email}</span></td>
      <td><a href='mailto:{email}'><img src='logo/Email1.png' alt=''></a></td>
      <td><span>{alert_new_design}</span></td>
      <td><span>{ddetailcomfirm}</span></td>
      <td><span>{message}</span></td>
      <td><span>{dt}</span></td>
    </tr>
	";
	echo $dbFun->mysql_funX_Repeter("Select rm.fname,rm.lname,rm.email,dcm.contact_no,dcm.alert_new_design,dcm.ddetailcomfirm,dcm.dt,dcm.message,dm.title from design_contact_master as dcm INNER JOIN registration_master as rm ON dcm.user_id = rm.user_id INNER JOIN design_master as dm ON dcm.deg_id = dm.deg_id where dcm.designer_id = '".$_SESSION['uid']."'",$templet);
	?>
   
  </table>
</div>
