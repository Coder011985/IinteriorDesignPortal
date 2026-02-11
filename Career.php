<div class="general-title bg-color">
  <h2> Interior Designer Job Description &amp; Requirements</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<div class="container site-wrapper">
  <div class="row">
    <?php 
	 $templet = "
	 <div class='col-md-4 col-sm-6 col-xs-12'>
      <div class='project-inner-caption' style='margin-bottom: 30px;'> 
        <div class='project-title'>
          <h3> {job_titel}</h3>
        </div>
        <p> <i class='fa fa-user'></i> {position}</p>
        <p> <i class='fa fa-briefcase'></i> {exprience}</p>
        <div class='row'>
          <div class='col-sm-6 text-left'> <a class='btn orange-btn btn-xs' href='index.php?page=CarrerDetails&id={id_carrier}'><i class='fa fa-arrow-circle-o-right'></i> More</a> </div>
          <div class='col-sm-6 text-right'> <a class='btn orange-btn btn-xs' href='index.php?page=CarrerDetails&id={id_carrier}'><i class='fa fa-star'></i> Apply</a> </div>
        </div>
      </div>
    </div>
	 ";
	 echo $dbFun->mysql_funX_Repeter("Select * from carrier_master where status=1",$templet);
	?>
  </div>
</div>
