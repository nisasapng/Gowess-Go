<?php 
session_start();
include('includes/config.php');
include('includes/format_rupiah.php');
error_reporting(0);
?>

<!DOCTYPE HTML>
  <html lang="en">
    <head>
      <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
      <meta http-equiv="X-UA-Compatible" content="IE=edge">
      <meta name="viewport" content="width=device-width,initial-scale=1">
      <meta name="keywords" content="">
      <meta name="description" content="">
      <title>Rental Sepeda | Daftar Sepeda</title>
      <!--Bootstrap -->
      <link rel="stylesheet" href="assets/css/bootstrap.min.css" type="text/css">
      <!--Custome Style -->
      <link rel="stylesheet" href="assets/css/style.css" type="text/css">
      <!--OWL Carousel slider-->
      <link rel="stylesheet" href="assets/css/owl.carousel.css" type="text/css">
      <link rel="stylesheet" href="assets/css/owl.transitions.css" type="text/css">
      <!--slick-slider -->
      <link href="assets/css/slick.css" rel="stylesheet">
      <!--bootstrap-slider -->
      <link href="assets/css/bootstrap-slider.min.css" rel="stylesheet">
      <!--FontAwesome Font Style -->
      <link href="assets/css/font-awesome.min.css" rel="stylesheet">
      <!-- Icon -->
      <link rel="shortcut icon" href="assets/images/favicon-icon/favfav.png">
      <link href="https://fonts.googleapis.com/css?family=Lato:300,400,700,900" rel="stylesheet">
    </head>
    <body>

      <!--Header--> 
      <?php include('includes/header.php');?>
      <!-- /Header --> 

      <!--Page Header-->
      <section class="page-header listing_page">
        <div class="container">
          <div class="page-header_wrap">
            <div class="page-heading">
              <h1>Daftar Sepeda</h1>
            </div>
            <ul class="coustom-breadcrumb">
              <li><a href="#">Beranda</a></li>
              <li>Daftar Sepeda</li>
            </ul>
          </div>
        </div>
        <!-- Dark Overlay-->
        <div class="dark-overlay"></div>
      </section>
      <!-- /Page Header--> 

<!-- Listing -->
<section class="listing-page">
  <div class="container">
    <div class="row">
      <div class="col-md-12 text-left"> 
        <div class="result-sorting-wrapper">
          <div class="sorting-count">
            <?php 
            // Query for Listing count
            $sql = "SELECT id_sepeda from sepeda";
            $query = mysqli_query($koneksidb,$sql);
            $cnt = mysqli_num_rows($query);
           ?>
            <p><span><?php echo htmlentities($cnt);?> Sepeda</span></p>
          </div>
        </div>

        <?php 
    $sql1 = "SELECT sepeda.*,merek.* FROM sepeda,merek WHERE merek.id_merek=sepeda.id_merek";
    $query1 = mysqli_query($koneksidb,$sql1);
    if(mysqli_num_rows($query1)>0)
    {
      while($result = mysqli_fetch_array($query1))
      { 
 ?>
      <div class="product-listing-m gray-bg" style="width: 65%; float: center; margin: 1%;"> <!-- Added width, float, and margin styles -->
        <div class="product-listing-img"><img src="admin/img/vehicleimages/<?php echo htmlentities($result['image1']);?>" class="img-responsive" alt="Image" /> </a> 
        </div>
        <div class="product-listing-content">
          <h5><a href="vehical-details.php?vhid=<?php echo htmlentities($result['id_sepeda']);?>"><?php echo htmlentities($result['nama_merek']);?>, <?php echo htmlentities($result['nama_sepeda']);?></a></h5>
          <p class="list-price"><?php echo htmlentities(format_rupiah($result['harga']));?> / Hari</p>
            <ul>
              <li><i class="fa fa-calendar" aria-hidden="true"></i><?php echo htmlentities($result['tahun']);?> </li>
              <li><i class="fa fa-bicycle" aria-hidden="true"></i><?php echo htmlentities($result['jenis']);?></li>
            </ul>
            <a href="vehical-details.php?vhid=<?php echo htmlentities($result['id_sepeda']);?>" class="btn">Lihat Detail <span class="angle_arrow"><i class="fa fa-angle-right" aria-hidden="true"></i></span></a>
        </div>
      </div>
    <?php }}?>
  </div>
</div>
</section>
<!-- /Listing -->

      <!--Footer -->
      <?php include('includes/footer.php');?>
      <!-- /Footer--> 

      <!--Login-Form -->
      <?php include('includes/login.php');?>
      <!--/Login-Form --> 

      <!--Register-Form -->
      <?php include('includes/registration.php');?>

      <!--/Register-Form --> 

      <!--Forgot-password-Form -->
      <?php include('includes/forgotpassword.php');?>

      <!-- Scripts --> 
      <script src="assets/js/jquery.min.js"></script>
      <script src="assets/js/bootstrap.min.js"></script> 
      <script src="assets/js/interface.js"></script> 
      <!--bootstrap-slider-JS--> 
      <script src="assets/js/bootstrap-slider.min.js"></script> 
      <!--Slider-JS--> 
      <script src="assets/js/slick.min.js"></script> 
      <script src="assets/js/owl.carousel.min.js"></script>

    </body>
  </html>
