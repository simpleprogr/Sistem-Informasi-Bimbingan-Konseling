<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <title>Aplikasi BK</title>

    <!-- Bootstrap core CSS -->
    <link href="assets/css/bootstrap.css" rel="stylesheet">

    <!-- Add custom CSS here -->
    <link href="assets/css/sb-admin.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/font-awesome/css/font-awesome.min.css">
     <!-- JavaScript -->
    <script src="assets/js/jquery.js"></script>
    <script src="assets/js/bootstrap.js"></script>
  </head>

<body>
<div id="wrapper">
<?php 
include"header.php";
?>

 <?php
require_once('koneksi.php');
if(isset($_GET['id'])){

  $id=($_GET['id']);

 
                      $query="SELECT * FROM tab_konsultasi where kode_konsultasi='$id'";
                      $result=mysqli_query($koneksi,$query);
                      if(!$result){
                        die("query error:".mysqli_errno($koneksi)."-".mysqli_error($koneksi));
                      }


                      $data=mysqli_fetch_assoc($result);
                      $kode_konsultasi=$data["kode_konsultasi"];
                     
                  }else{
                    //apabila tidak ada GET id akan di redirect ke jurusan.php
                    header("location:index.php");
                  }
                  ?>



</div><!-- /.navbar-collapse -->
      </nav>
 <div id="page-wrapper">
<div class="row" id="contentInput" >
          <div class="col-lg-12">
            <h1>Siswa</h1>
            <ol class="breadcrumb">
              <li class="active"> Master Data</li>
              <li class="active">Siswa</li>
              <li class="active">Edit Data Siswa</li>
            </ol>
          
      
  


<form  action="aksiEdit_konsultasi.php" class="form-horizontal" method="POST" enctype="multipart/form-data">
                  <input type="hidden" class="form-control" name="kode_konsultasi" id="kode_konsultasi" value="<?php echo $data['kode_konsultasi'];?>">
                  <input type="hidden" class="form-control" name="tgl_konsultasi" id="tgl_konsultasi" value="<?php echo $data['tgl_konsultasi'];?>">
                  <input type="hidden" class="form-control" name="nis" id="nis" value="<?php echo $data['nis'];?>">
                  <div class="form-group form-group-sm">
                    <label class=" control-label col-sm-3" for="txtkeluhan" control-label">KELUHAN</label>
                    <div class="col-sm-5">
                    <input type="textarea" class="form-control" name="txtkeluhan" id="txtkeluhan" value="<?php echo $data['keluhan'];?>" readonly>
                </div>
              </div>
                 <div class="form-group form-group-sm">
                    <label class="control-label col-sm-3">SARAN</label>
                    <div class="col-sm-5">
                    <input type="textarea" class="form-control" name="txtsaran" id="txtsaran" value="<?php echo $data['saran_bk'];?>">
                </div>
              </div>                
              		<div class="form-group form-group=sm">
                    <center><input type="submit" align="right" class="btn btn-success"  value="Simpan" name="edit"></center>
                </div>
                
                </form>