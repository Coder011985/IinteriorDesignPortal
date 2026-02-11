<div class="general-title bg-color">
  <h2> Product</h2>
  <div class="title-devider"> </div>
</div>
<?php 

?>
<!--Product-->
<div class="products">
  <div class="container">
    <div class="row">
      <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12">
        <div class="box">
          <h4 class="box-title"> <a href="index.php?page=Gallary">Category</a></h4>
          <ul class="list1">
            <?php 
		  $templet = "
		   <li> <a href='index.php?page=Gallary&id={cat_id}'> <i class='fa fa-chevron-circle-right'></i>&nbsp;&nbsp;{category_name}</a> </li>
		  
		  ";
		  echo $dbFun->mysql_funX_Repeter("Select * from category_master",$templet);
		  
		  ?>
          </ul>
        </div>
      </div>
      <div class="col-lg-8 col-md-8 col-sm-12 col-xs-12">
        <div class="row">
          <?php 
		$Gtemplet ="
		<div class='col-sm-6 col-md-4 project-item'>
            <div class='thumbnail projects-thumbnail'> 
				<a href='index.php?page=GallaryDetail&id={deg_id}'>
					<img src='{d_image}' alt='{title}' style='height:160px;'>
				</a> 
			</div>
            <div class='project-inner-caption'> 
              <!-- Title -->
              <div class='project-title'>
                <h4><a href='index.php?page=GallaryDetail&id={deg_id}'> {title}</a> </h4>
              </div>
              <!-- City and Date -->
              <p> <i class='fa fa-rupee'></i>&nbsp;
                {ppsf}</p>
              <p> <i class='fa fa-calendar'></i>&nbsp;{dt}</p>
            </div>
          </div>
		";
		if(isset($_REQUEST['id']))
		{
			echo $dbFun->mysql_funX_Repeter("Select * from design_master where cat_id='".$_REQUEST['id']."'",$Gtemplet);	
		}
		else
		{
			echo $dbFun->mysql_funX_Repeter("Select * from design_master",$Gtemplet);	
		}
		
		
		?>
        </div>
      </div>
    </div>
  </div>
</div>
