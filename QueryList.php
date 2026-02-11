<div class="general-title bg-color">
  <h2> Queries List</h2>
  <div class="title-devider"> </div>
</div>
<!--Query List-->
<div class="site-wrapper"> 
  <!-- Blog Inner -->
  <div class="container">
    <div class="row">

      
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
query_master as q Inner JOIN category_master as c ON q.cat_id = c.cat_id LEFT join q_answer_master as qa ON q.query_id = qa.query_id ",$templet);
	  
	  ?>
    </div>
  </div>
</div>
