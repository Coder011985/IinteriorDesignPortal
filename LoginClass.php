<?php 
				require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();			
										
											$txtUsername = $_POST['txtUsername'];
											$txtPassword = $_POST['txtPassword'];
											$result = $dbFun->mysql_funX_ExecuteReader("Select * from registration_master where uname='$txtUsername' and password='$txtPassword'");
											if($result == 1)
											{
												session_start();
												$res = $dbFun->mysql_funX_GetDataSet("Select * from registration_master where uname='$txtUsername' and password='$txtPassword'");
												foreach($res as $data)
												{
													if($data['ut_id'] == 1)
													{
														$_SESSION['clint'] = "clint";
													}
													else
													{
														$_SESSION['user'] = "user";
													}
													$_SESSION['uid'] = $data['user_id'];
													
												}
												$_SESSION['member'] = strtoupper($txtUsername);
												$_SESSION['uname'] = strtoupper($txtUsername);
												
												$txtPassword=$txtUsername="";
												header("Location:index.php?page=Home");
												//header("Refresh:0; url=page2.php");
											}
											else
											{
												echo "<script>
												alert('Username or Password is worng.');
												 window.location.replace(\"index.php?page=Login\");
												</script>";
											}

											
										
									
									?>