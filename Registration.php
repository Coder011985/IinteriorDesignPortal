<?php
$dropUserType =$dropCity=$dropState=$msg="";
require_once('master/DBFunctions.php'); 
$dbFun = new DBFunctiion();

?>
<div class="general-title bg-color">
  <h2> Registration</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<div class="bg-color">
  <div class="container">
    <div class="col-lg-12" id="contact">
      <div id="message"> </div>
      <div id="contactform">
        <fieldset>
          <div class="col-md-6 form-horizontal">
            <div class="form-group">
              <label class="control-label col-lg-3"> First Name  </label>
              <div class="col-lg-9">
                <input name="txtfname" pattern="[a-zA-Z\s]+" type="text" required="required" id="txtfname" class="form-control" placeholder="firstName">
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Last Name</label>
              <div class="col-lg-9">
                <input name="txtlname" pattern="[a-zA-Z\s]+" type="text" required="required" id="txtlname" class="form-control" placeholder="lastName">
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Gender</label>
              <label class="control-label col-lg-2"> </label>
              <div class="col-lg-1"> 
              <label for="rdo1" class="radio">  <input style="width:auto" id="rdo1" type="radio" name="rdo1" checked="checked" value="Male">
                Male</label> </div>
              <label class="control-label col-lg-2"> </label>
              <div class="col-lg-1"> 
                <label for="rdo2" class="radio"><input style="width:auto"  id="rdo2" type="radio" name="rdo1" value="Female">
                Female</label></div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Date oF Birth </label>
              <div class="col-lg-3">
                <select name="dropDate" required aria-required="true" id="dropDOB" class="form-control" placeholder="DD">
                  <option value="">DD</option>
                  <?php
                  for($i = 1; $i <= 31; $i++)
				  {
					  
						  echo " <option value='$i'>$i</option>";
					  
					  
				  }
				  ?>
                </select>
              </div>
              <div class="col-lg-3">
                <select name="dropMonth" required aria-required="true" id="dropMonth" class="form-control" placeholder="MM">
                  <option value="">MM</option>
                 <?php
                  for($i = 1; $i <= 12; $i++)
				  {
					  
						  echo " <option value='$i'>$i</option>";
					  
					  
				  }
				  ?>
                </select>
              </div>
              <div class="col-lg-3">
                <select name="dropYear" required aria-required="true" id="dropYear" class="form-control" placeholder="YYYY">
                  <option value="">YYYY</option>
                  <?php
                  for($i = 2005; $i >= 1970; $i--)
				  {
					 
						  echo " <option value='$i'>$i</option>";
					  
					  
				  }
				  ?>
                </select>
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Username </label>
              <div class="col-lg-9">
                <input name="txtuname" value="" type="text" required="required" id="txtuname" class="form-control" placeholder="username">
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Passsward </label>
              <div class="col-lg-9">
                <input name="txtpass" value="" type="password" required="required" id="txtpass" class="form-control" placeholder="passward">
              </div>
            </div>
          
            <div class="form-group">
              <label class="control-label col-lg-3"> Email </label>
              <div class="col-lg-9">
                <input name="txtemail" value="" type="email" id="txtemail" class="form-control" placeholder="Email">
              </div>
            </div>
          </div>
          
          <!-- Message -->
          <div class="col-md-6 form-horizontal">
            <div class="form-group">
              <label class="control-label col-lg-3"> Address </label>
              <div class="col-lg-9">
                <textarea name="txtadd" rows="2" required="required" cols="20" id="txtadd" class="form-control" placeholder="Address"></textarea>
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> User Type </label>
              <div class="col-lg-9">
               <?php 
			  $dbFun->mysql_funX_FillDropDownList("dropUserType","usertype_master","usertype","ut_id",$dropUserType,"City","form-control");
			  ?>
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> City  </label>
              <div class="col-lg-9">
               <?php 
			  $dbFun->mysql_funX_FillDropDownList("dropCity","city_master","city","city_id",$dropCity,"City","form-control");
			  ?>
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> State  </label>
              <div class="col-lg-9">
              <?php 
			  $dbFun->mysql_funX_FillDropDownList("dropState","state_master","state","state_id",$dropState,"State","form-control");
			  ?>
              </div>
            </div>
            
            <div class="form-group">
              <label class="control-label col-lg-3"> Mobile Number  </label>
              <div class="col-lg-9">
                <input name="txtMo" pattern="[0-9]{10,15}" type="tel" required="required" id="txtMo" class="form-control" placeholder="Mobile Number">
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Security question  </label>
              <div class="col-lg-9">
                <select name="dropSQ" required aria-required="true"  id="dropSQ" class="form-control">
                  <option value="">--Security Question--</option>
                  <option value="Who is your Best Friend?" >Who is your Best Friend?</option>
                  <option value="what is your Favourite Colour?">what is your Favourite Colour?</option>
                  <option value="which movie do you like?">which movie do you like?</option>
                </select>
              </div>
            </div>
            <div class="form-group">
              <label class="control-label col-lg-3"> Security Answer </label>
              <div class="col-lg-9">
                <input name="txtans" type="text" id="txtans"  class="form-control" placeholder="security answer">
              </div>
            </div>
          </div>
          
          <!-- Submit Button -->
          <div class="col-md-12 text-center"> 
          <input type="submit" name="btnSubmit" value="Register" class="btn btn-default btn-submit submit"/>
          <?php 
		  if(isset($_POST['btnSubmit']))
		  {
			  $txtFName = $_POST['txtfname'];
			  $txtlname = $_POST['txtlname'];
			  $rdo1 = $_POST['rdo1'];
			  $dob = $_POST['dropDate']."/".$_POST['dropMonth']."/". $_POST['dropYear'];
			  $txtuname = $_POST['txtuname'];
			  $txtpass = $_POST['txtpass'];
			  $txtemail = $_POST['txtemail'];
			  $txtadd = $_POST['txtadd'];
			  $dropUserType = $_POST['dropUserType'];
			  $dropCity = $_POST['dropCity'];
			  $dropState = $_POST['dropState'];
			  $txtMo = $_POST['txtMo'];
			  $dropSQ = $_POST['dropSQ'];
			  $txtans = $_POST['txtans'];
			  $dt = date("d/M/y");
			  $result = $dbFun->mysql_funX_GetDataSet("Select * from registration_master where email='$txtemail' OR uname='$txtuname'");
			  if(mysql_fetch_row($result) > 0)
			  {
				  echo "<div class='alert alert-success'>This email or Username is Allready Exist.</div>";
			  }
			  else
			  {
			  
			  $dbFun->mysql_funX_ExecuteNonQuery("Call registration_masterAddUpdate(NULL,'$dropUserType','$txtFName','$txtlname','$rdo1','$dob','$txtuname','$txtpass','$txtemail','$txtadd','$dropCity','$dropState','$txtMo','$dropSQ','$txtans','$dt')");
			  echo "<div class='alert alert-success'>Successfully Register.</div>";
			  }
			  
		  }
		  ?>
         </div>
          
        </fieldset>
      </div>
    </div>
  </div>
</div>
