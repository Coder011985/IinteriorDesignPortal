<div class="general-title bg-color">
  <h2> FAQs</h2>
  <div class="title-devider"> </div>
</div>
<!--Detail-->
<div style="text-align: center; font-size: x-large; margin-top: 30px;"> Solve Your All Problems With our FAQ Support Section... </div>
<div style="text-align: center; font-size: medium; margin: 20px auto 30px auto; width: 700px;"> We have compiled frequently asked questions on this page. For other questions and more information, please contact us. The Web Portal “Interior Designer” for Professionals is a great
  option for professionals who are experts in their respective trades and know how
  to ensure customer satisfaction. </div>
<!--Data-->
<div class="container" style="padding-bottom:30px;">
  <div class="panel-group" id="accordion" role="tablist" aria-multiselectable="true">
    
       <?php 
	 

$templet = "<div class='panel panel-default'>
      <div class='panel-heading' role='tab' id='headingOne'>
        <h4 class='panel-title'> <a role='button' data-toggle='collapse' data-parent='#accordion' href='#collapse{faq_id}' aria-expanded='true' aria-controls='collapseOne'>
		Question : {faq_que}
		 </a> </h4>
      </div>
      <div id='collapse{faq_id}' class='panel-collapse collapse' role='tabpanel' aria-labelledby='headingOne'>
        <div class='panel-body'> {faq_ans}</div>
      </div>
       </div>";
	   
	   echo $dbFun->mysql_funX_Repeter("Select * from faq_master where status=1",$templet);
	   
	   ?>
    
  </div>
</div>
