<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>Interior Designer</title>
<!-- Meta Tags -->
<meta charset="utf-8">
<!--[if IE]><meta http-equiv='X-UA-Compatible' content='IE=edge,chrome=1'><![endif]-->
<meta name="description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1">
<!-- Favicon-->
<link rel="icon" type="image/png" href="assets/img/favicon.ico">
<!-- Css Global Compulsory -->
<link rel="stylesheet" href="assets/plugins/bootstrap/css/bootstrap.min.css">
<!-- Css Implementing Plugins -->
<link rel="stylesheet" href="assets/plugins/font-awesome/css/font-awesome.min.css">
<!-- Css Theme -->
<link rel="stylesheet" href="assets/css/style.css">
<link href="assets/css/sitecss.css" rel="stylesheet" type="text/css" />
<style type="text/css">
select.form-control, input[type="file"].form-control {
	height: 44px;
}
#project-gallary .col-md-3 {
	padding-right: 0;
	padding-left: 0;
}
#project-gallary {
	margin-top: 10px;
}
#project-gallary img {
	height: 200px;
}
#product-detail img {
	width: 100%;
</style>
</style>
<!-- Web Fonts -->
<link href='http://fonts.googleapis.com/css?family=Open+Sans:400,300,600&subset;=latin,cyrillic'
        rel='stylesheet' type='text/css'>
<link rel="stylesheet" href="assets/fonts/montserrat/style.css">
<!-- Analytics -->
<script>
        (function (i, s, o, g, r, a, m) {
            i['GoogleAnalyticsObject'] = r; i[r] = i[r] || function () {
                (i[r].q = i[r].q || []).push(arguments)
            }, i[r].l = 1 * new Date(); a = s.createElement(o),
          m = s.getElementsByTagName(o)[0]; a.async = 1; a.src = g; m.parentNode.insertBefore(a, m)
        })(window, document, 'script', '//www.google-analytics.com/analytics.js', 'ga');

        ga('create', 'UA-53016924-1', 'auto');
        ga('send', 'pageview');

        </script>
<!-- Analytics -->
<style type="text/css">
	select.form-control,input.form-control {
	height: 50px;
	}
.topbar .blogin a {
	margin-right: 10px;
	color: #D63529;
}
.topbar .blogin a i {
	margin-right: 5px;
}
.topbar {
	padding: 10px;
	background-color: #F2F2F2;
}
</style>
</head>
<?php 
require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();
$msg="";
session_start();
?>
<body>
<form action="<?php 
		if(isset($_REQUEST['page']))
		{
			
			if($_REQUEST['page'] == "Login")
			{
					echo "LoginClass.php";
			}
			else
			{
					echo "index.php?page=".$_REQUEST['page'];
			}
		} 
		else
		{
			echo "Home.php";
		}
		if(isset($_REQUEST['mode']))
		{
			echo "&mode=".$_REQUEST['mode'];
		} 
		if(isset($_REQUEST['id']))
		{
			echo "&id";
			echo "=".$_REQUEST['id'];
		}
		
		?>" method="post" enctype="multipart/form-data">
  <div class="topbar">
    <div class="container">
      <div class="row">
        <div class="col-lg-4 col-md-4 col-sm-12 col-xs-12">
          <?php 
					if(!isset($_SESSION['member']))
					{
					
					?>
          <div id="pnlBLogin1" class="blogin"> <a class="" href="index.php?page=RegisterForm"><i class="fa fa-user"></i>Register</a> <a class=""
                            href="index.php?page=Login"><i class="fa fa-sign-in"></i>Login</a> </div>
          <?php 
					}
					?>
          <?php 
					if(isset($_SESSION['member']))
					{
					
					?>
          <div id="pnlALogin1" class="blogin"> <a class="" href="#">Welcome <span id="lblUsername" class="label label-primary"><?php echo $_SESSION['uname']; ?></span></a> <a id="lnkLogout" class="" href="Logout.php"><i class="fa fa-lock"></i>Logout</a> </div>
          <?php 
					}
					?>
        </div>
        <?php 
				if(isset($_SESSION['member']))
				{
				
				?>
        <div class="col-lg-8 col-md-8 col-sm-12 col-xs-12">
          <?php 
				if(isset($_SESSION['user']))
				{
				
				?>
          <div id="PanelUser" class="blogin text-right"> <a href="index.php?page=Design">Add Design</a> <a class="" href="index.php?page=DesignContent"> Add Design Content</a> <a class="" href="index.php?page=Query">Post Query</a> <a class="" href="index.php?page=EditProfile">Edit Profile</a> <a class="" href="index.php?page=Feedback">Feedback</a> <a class="" href="index.php?page=Inbox">Inbox</a> <a class="" href="index.php?page=UserAccount">My Account</a><a class="" href="index.php?page=ChagePassword">Change Password</a> </div>
          <?php 
				}
				if(isset($_SESSION['clint']))
				{
				
				?>
          <div id="Panelclient" class="blogin text-right"> 
          <a class="" href="index.php?page=PostProject">Post Project</a> <a class="" href="index.php?page=ClintAccount">My Account</a> <a class="" href="index.php?page=EditProfile">Edit Profile</a> <a class="" href="index.php?page=Feedback">Feedback</a> </div>
          <?php 
				}
				?>
        </div>
        <?php 
				}
				?>
      </div>
    </div>
  </div>
  <!-- Header (navigation menu, and logo) -->
  <nav class="navbar navbar-default header-navbar" role="navigation">
    <div class="container">
      <div class="row">
        <div class="col-md-4"> 
          <!-- Brand and toggle get grouped for better mobile display -->
          <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#bs-example-navbar-collapse-1"> <span class="sr-only">Toggle navigation</span> <span class="icon-bar"></span><span
                                class="icon-bar"></span><span class="icon-bar"></span> </button>
            <a class="navbar-brand" href="Index.php"> 
            <!-- Logo Image --> 
            <img src="assets/img/logo-header.png" alt="Specifie an alternate text for an image"> </a> </div>
        </div>
        <div class="col-md-8"> 
          <!-- Collect the nav links, forms, and other content for toggling -->
          <div class="collapse navbar-collapse" id="bs-example-navbar-collapse-1">
            <ul class="nav navbar-nav navbar-right">
              <li class="active"><a href="Index.php">Home</a></li>
              <li><a href="index.php?page=About">About</a></li>
              <!-- Dropdown -->
              <li><a href="index.php?page=Gallary">Gallary</a> </li>
              <!-- Dropdown -->
              <li><a href="index.php?page=Project">Project</a></li>
              <li><a href="index.php?page=QueryList">Query</a></li>
              <li class=""><a href="index.php?page=Carrer">Carrer</a> </li>
              <li class=""><a href="index.php?page=OurClints">OurClient</a> </li>
              <li class=""><a href="index.php?page=FAQs">F.A.Q'S</a> </li>
              <li><a href="index.php?page=Contact">Contactus</a></li>
            </ul>
          </div>
        </div>
      </div>
      <!-- /row --> 
    </div>
    <!-- /container --> 
  </nav>
  <!-- End Header --> 
  <!--Content Pages Here-->
  <div id="content">
    <?php 
		if(isset($_REQUEST['page']))
		{
			//echo $_REQUEST['page'];
			$result = $dbFun->mysql_funX_ExecuteReader("Select * from page_master where user_type='Visiter' and page_menu_name='".$_REQUEST['page']."'");
			if($result == 1)
			{
				$res = $dbFun->mysql_funX_GetDataSet("Select * from page_master where user_type='Visiter' and page_menu_name='".$_REQUEST['page']."'");
				foreach($res as $data)
				{
					//echo $data['page_php_name'];
					include($data['page_php_name']);
				}
			}
			else
			{
				$result = $dbFun->mysql_funX_ExecuteReader("Select * from page_master where user_type='User' and page_menu_name='".$_REQUEST['page']."'");
				if($result == 1)
				{
					$res = $dbFun->mysql_funX_GetDataSet("Select * from page_master where user_type='User' and page_menu_name='".$_REQUEST['page']."'");
					
					if(isset($_REQUEST['mode']))
					{
						foreach($res as $data)
						{
							include($data['page_php_add_name']);
						}
					}
					else
					{
						foreach($res as $data)
						{
							//echo $data['page_php_name'];
							$addpage = $data['page_php_add_name'];
							include($data['page_php_name']);
						}
					}
				}
				else
				{
					$result = $dbFun->mysql_funX_ExecuteReader("Select * from page_master where user_type='Clint' and page_menu_name='".$_REQUEST['page']."'");
					if($result == 1)
					{
						$res = $dbFun->mysql_funX_GetDataSet("Select * from page_master where user_type='Clint' and page_menu_name='".$_REQUEST['page']."'");
						
						if(isset($_REQUEST['mode']))
						{
							foreach($res as $data)
							{
								include($data['page_php_add_name']);
							}
						}
						else
						{
							foreach($res as $data)
							{
								//echo $data['page_php_name'];
								$addpage = $data['page_php_add_name'];
								include($data['page_php_name']);
							}
						}
					}	
				}
			}
		}
		else
		{
			include("Home.php");
		}
	?>
  </div>
  
  <!--Content Pages End Here--> 
  <!--Footer-->
  <div id="footer">
    <div class="container">
      <div class="row"> 
        <!-- Copyright -->
        <div class="col-md-4 text-center">
          <p> Copyright 2015 © Interior Design Portal</p>
        </div>
        <!-- Footer Social Icons -->
        <div class="col-md-4 text-center"> <a href="#"><i class="fa fa-facebook fa-lg"></i></a><a href="#"><i class="fa fa-twitter fa-lg"> </i></a><a href="#"><i class="fa fa-pinterest-square fa-lg"></i></a><a href="#"><i
                        class="fa fa-dribbble fa-lg"></i></a><a href="#"><i class="fa fa-behance fa-lg"></i> </a> </div>
        <!-- Up Button -->
        <div class="col-md-4 back-to-top"> <a href="#"><i class="fa fa-angle-up fa-2x pull-right"></i></a> </div>
      </div>
      <!-- /row --> 
    </div>
    <!-- /container --> 
  </div>
</form>
<!--Javascript--> 
<!-- Js Global Compulsory  --> 
<script src="assets/plugins/jquery-1.11.1.min.js"></script> 
<script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script> 
<!-- Js Implementing Plugins  --> 
<script src="assets/plugins/moderniz.js"></script> 
<!-- Js Theme  --> 
<script src="assets/js/app.js"></script>
</body>
</html>