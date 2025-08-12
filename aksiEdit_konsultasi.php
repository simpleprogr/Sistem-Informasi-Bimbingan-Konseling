<?php
require_once'koneksi.php';

if(@$_POST['edit']){
	$kode_konsultasi=mysqli_real_escape_string($koneksi,$_POST['kode_konsultasi']);
	$tgl_konsultasi=mysqli_real_escape_string($koneksi,$_POST['tgl_konsultasi']);
		$nis=mysqli_real_escape_string($koneksi,$_POST['nis']);
       	$keluhan=mysqli_real_escape_string($koneksi,$_POST['txtkeluhan']);
       	$saran_bk=mysqli_real_escape_string($koneksi,$_POST['txtsaran']);
	
		$perintah="UPDATE tab_konsultasi SET nis='$nis', tgl_konsultasi='$tgl_konsultasi', keluhan='$keluhan', saran_bk='$saran_bk' WHERE kode_konsultasi='$kode_konsultasi'";

			$aksi=mysqli_query($koneksi,$perintah);
			if($aksi){
				echo"<script>alert('Berhasil dirubah')</script>";
    			echo"<script>location='konsultasi.php';</script>";
    			
			}else{
				die("Query gagal dijalankan:".mysqli_errno($koneksi)."-".mysqli_error($koneksi));
				echo"Maaf, terjadi kesalahan saat mencoba menyimpan data ke database";
				echo"<br><a href='edit_konsultasi.php'>Kembali</a>";
			}	
}


?>