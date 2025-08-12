<?php
require_once('koneksi.php');

$id=mysqli_real_escape_string($koneksi,$_GET['id']);

$aksi=mysqli_query($koneksi,"delete from tab_konsultasi where kode_konsultasi='$id'");

header("location:konsultasi.php");

?>