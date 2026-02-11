
<div class="general-title bg-color">
  <div class="row">
    <div class="col-sm-12 col-xs-12">
      <h2><?php echo $_REQUEST['page']." Data" ?></h2>
      <div class="title-devider"> </div>
    </div>
    <div class="col-sm-12 col-xs-12 text-center"> <a href="Index.php?page=<?php echo $_REQUEST['page']; ?>&mode=Add" class="btn btn-danger"><i class="fa fa-plus"></i></a> <a href="Index.php?page=<?php echo $_REQUEST['page']; ?>" class="btn btn-danger"><i class="fa fa-refresh"></i></a> </div>
  </div>
</div>
<!--Page Data-->
<div class="container" style="margin-top:30px;">
  <div class="col-lg-12" style="overflow: scroll; max-height:600px;">
    <?php 
		
		//require_once('../master/DBFunctions.php'); 
//$dbFun = new DBFunctiion();
		$result = $dbFun->mysql_funX_GetDataSet("Select * from page_listing_data where page_name='".$_REQUEST['page']."'");
		foreach($result as $data)
		{
			//echo $data['tblname']," , ",$data['tbl_coloms']," , ",$data['tbl_idcolom'];"index.php?page=".$_REQUEST['page'].""
			$dbFun->mysql_funX_GridView($data['tblname'],$data['tbl_coloms'],$data['tbl_idcolom'],$data['tbl_currentpage'],$data['tbl_editpage'],"table table-bordered table-hover");
		}
		?>
  </div>
</div>
