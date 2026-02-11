<div class="general-title bg-color">
  <h2> Query Detail</h2>
  <div class="title-devider"> </div>
</div>
<!--Page Data-->
<?php 
if(isset($_REQUEST['id']))
{

?>
<div class="site-wrapper"> 
  <!-- Blog Inner -->
  <div class="container">
    <div class="row"> 
      <!-- Post Information (image, title, date and description of post) -->
            <?php 
	  

$templet = "

<div class='thumbnail blog-inner'> 
        <!-- Image -->
        <div class='caption'> 
          <!-- Title -->
          <div class='blog-title'>
            <h3>{subject}</h3>
          </div>
          <!-- Date, Comments, Views -->
          <div class='blog-meta'> <span><i class='fa fa-calendar'></i>&nbsp;&nbsp;{date}</span><span><i class='fa fa-comment'></i>&nbsp;{countAns}</span><span><i class='fa fa-eye'></i>&nbsp;{category_name}</span></div>
          <!-- Post Description -->
          <div class='blog-post-details'>
            <p>{message}</p>
          </div>
          <div class='text-right'>
            <a id='lnkViewMore' href='index.php?page=QueryAns&id={query_id}'
                                        css='btn black-btn'> View More </a>
          </div>
        </div>
      </div>
";
	  
	  echo $dbFun->mysql_funX_Repeter("Select c.category_name, count(qa.q_ans_id) as countAns,q.date,q.query_id,q.subject,q.message from
query_master as q Inner Join q_answer_master as qa ON q.query_id = qa.query_id Inner JOIN category_master as c ON q.cat_id = c.cat_id where q.query_id='".$_REQUEST['id']."'",$templet);
	  
	  ?>
      
      <!-- User Comments (image, title, date and description of comments) -->
      <?php 
			if(isset($_POST['btnSubmit']))
			{
				$txtAns = $_POST['txtMessage'];
				$uid = $_SESSION['uid'];
				$dt = date("d/M/y");
				$id= $_REQUEST['id'];
				
				
				$dbFun->mysql_funX_ExecuteNonQuery("Call q_answer_masterAddUpdate(NULL,'$id','$uid','$txtAns','$dt')");
				echo "<div class='alert alert-success'>Succesfully Send Your Answer.</div>";
			}
			?>
      <?php 
	  $Ctemplet = "
	  <div class='comments col-lg-12'> 
        <div class='media user-comment'> 
          
          <div class='media-body'> 
            <h5 class='media-heading'>{fname} {lname}</h5>
            
            <p> <small> {date} </small> </p>
           
            <p>{answer}</p>
          </div>
        </div>
        <!-- line under the comment --> 
        
      </div>
	  
	  ";
	  
	  echo $dbFun->mysql_funX_Repeter("Select r.fname,r.lname,qa.answer,qa.date from q_answer_master as qa Inner Join registration_master as r ON qa.user_id = r.user_id where qa.query_id='".$_REQUEST['id']."'",$Ctemplet);
	  ?>
      <!-- Comment Form (name, email and message input for comment form) -->
      <?php 
	  if(isset($_SESSION['member']))
	  {
	  ?>
      <div class="left-comment padding-bottom">
        <div class="comments-form" role="form"> 
          <!-- Name -->
          
          <div class="message-blog">
            <textarea class="form-control" name="txtMessage" required="required" placeholder="Answer"
                                    rows="7"></textarea>
          </div>
          <!-- Button -->
          <div class="button-blog text-center">
            <button type="submit" class="btn blog-btn" name="btnSubmit"> Answers</button>
            
          </div>
        </div>
      </div>
      <?php 
	  }
	  ?>
      <!-- End Comment Form --> 
    </div>
  </div>
</div>
<?php 
}

?>