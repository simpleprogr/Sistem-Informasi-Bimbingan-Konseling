<?php
require'koneksi.php';
if(@$_POST['simpan']){

	$id=mysqli_real_escape_string($koneksi,$_POST['id']);
	$tingkat=mysqli_real_escape_string($koneksi,$_POST['tingkat']);
	$huruf=mysqli_real_escape_string($koneksi,$_POST['txthuruf']);
	$tahun=mysqli_real_escape_string($koneksi,$_POST['tahun']);
	$wali=mysqli_real_escape_string($koneksi,$_POST['guru']);

	$th=substr($tahun,2,2);
	$kode=$tingkat."-".$huruf."/".$th;

	$perintah="UPDATE tab_kelas SET kode_kelas='$kode',tingkat='$tingkat',huruf='$huruf',tahun_pelajaran='$tahun',id_guru='$wali'  WHERE id_kelas='$id'";

	
	$aksi=mysqli_query($koneksi,$perintah) or die (mysqli_error($koneksi));

	if($aksi){
		echo"<script>alert('Berhasil dirubah')</script>";
    echo"<script>location='kelas.php';</script>";
     
	}else{
		echo "Error:".$perintah."<br>".mysqli_error($koneksi);
	}


}
?>
               