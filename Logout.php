<form action="Logout.php" method="post">
<?php 
session_start();
session_destroy();
session_unset();
header("Location:index.php");

?>
</form>