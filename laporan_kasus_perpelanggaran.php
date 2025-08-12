<?php
require('assets/phpfpdf/fpdf.php');
include'koneksi.php';

class PDF extends FPDF
{
  function Header(){
    //logo
    $this->Image('logo.png',10,14,30);
    $this->Ln(16);
     //geser kanan 35 mm
     $this->Cell(35);
     //judul
     $this->SetFont('Arial','B',12);
     $this->Cell(30,7,'Star One Education Center',0,1,'L');     
     $this->Cell(35);
     $this->SetFont('Arial','i',10);
     $this->Cell(30,7,'Sei Sikambing C. II, Kec. Medan Helvetia, Kota Medan, Sumatera Utara 20118',0,1,'L');
     //garis bawah double
     
     $this->Cell(270,1,'','B',1,'L');
     
     $this->Cell(270,1,'','B',0,'L');

     //line break 5mm
      $this->Ln(5);
      $this->SetFont('Arial','B','12');
      include'koneksi.php';
      if(@$_POST['cetak']){
  $ke=mysqli_real_escape_string($koneksi,$_POST['nama_pel']); 
  $tgl_awal=mysqli_real_escape_string($koneksi,$_POST['txt_tanggalawal']);
  $tgl_akhir=mysqli_real_escape_string($koneksi,$_POST['txt_tanggalakhir']);
$t_awal=date("d F Y",strtotime($tgl_awal));
$t_akhir=date("d F Y",strtotime($tgl_akhir));

  $query="SELECT * FROM tab_kasus as s JOIN tab_pelanggaran as p ON s.id_pelanggaran=p.id_pelanggaran WHERE p.nama_pelanggaran='$ke'";
  $result=mysqli_query($koneksi,$query) or die(mysqli_error($koneksi));;
  $data=mysqli_fetch_assoc($result);
                      $kela=$data["nama_pelanggaran"];
                      $po=$data['pengurangan_point'];
                      
}
      $this->Cell(270,7,'Laporan Kasus Peningkatan Siswa',0,1,'C');
      $this->Cell(270,7,'Peningkatan : '.$kela,0,1,'C');
      $this->Cell(270,7,'Plus Point : '.$po,0,1,'C');
      $this->Cell(270,7,'Periode '.$t_awal.' sampai '.$t_akhir,0,1,'C');
      
      //memberikan jarak agar tidak rapat

        $this->Cell(10,7,'',0,1);
        $this->SetFont('Arial','B',10);
        $this->Cell(10,20,'No',1,0,'C');
        $this->Cell(25,20,'Kode Kasus',1,0,'C');
        $this->Cell(50,20,'Tanggal Kasus',1,0,'C');
        $this->Cell(40,20,'Kode Siswa',1,0,'C');
         $this->Cell(50,20,'Nama Siswa',1,0,'C');
        $this->Cell(40,20,'Kelas',1,1,'C');
         
  }
  function Footer(){
    
    $this->SetY(-15);
    $this->SetFont('Arial','I',8);
    //page number
    $this->Cell(0,10,'Page'.$this->PageNo().'/{nb}',0,0,'C');
    //tanda tangan
   
  }
  
}
//instance objek dan memberikan pengaturan halaman pdf
$pdf=new PDF('L','mm','A4');
$pdf->AliasNbPages();
$pdf->SetMargins(15,15,15);
$pdf->AddPage();




//-------------Select data di database------------------------------
$no=1;
$pdf->SetFont('Arial','','10');


if(@$_POST['cetak']){
  $pel=mysqli_real_escape_string($koneksi,$_POST['nama_pel']);
   $tgl_awal=mysqli_real_escape_string($koneksi,$_POST['txt_tanggalawal']);
  $tgl_akhir=mysqli_real_escape_string($koneksi,$_POST['txt_tanggalakhir']);
$t_awal=date("d F Y",strtotime($tgl_awal));
$t_akhir=date("d F Y",strtotime($tgl_akhir));

$sql="SELECT * FROM tab_kasus as u JOIN tab_siswa as s ON u.nis=s.nis JOIN tab_kelas as k ON s.id_kelas=k.id_kelas JOIN tab_pelanggaran as p ON u.id_pelanggaran=p.id_pelanggaran WHERE p.nama_pelanggaran='$pel' and u.tgl_kasus between'$tgl_awal' and '$tgl_akhir'";
 $kasus=mysqli_query($koneksi,$sql) or die (mysqli_error($koneksi));
 

if(mysqli_num_rows($kasus)>0){
        while($row=mysqli_fetch_array($kasus)){


$pdf->Cell(10,20,$no++,1,0);
$pdf->Cell(25,20,$row['kode_kasus'],1,0);
$pdf->Cell(50,20,$row['tgl_kasus'],1,0);
$pdf->Cell(40,20,$row['nis'],1,0);
$pdf->Cell(50,20,$row['nama_siswa'],1,0);
$pdf->Cell(40,20,$row['kode_kelas'],1,1);


}
}else{

    echo"<script>alert('Maaf data tidak ditemukan!')</script>";
    echo"<script>location='laporan_kasus.php';</script>";
}
} 

//tanda tangan
$tgl=date("d F Y");
$pdf->Ln(8);
      $pdf->SetFont('Arial','B',9);
      $pdf->Cell(140);
     $pdf->Cell(30,5,'Medan,'.$tgl,0,1,'C');
     $pdf->SetFont('Arial','B',9);
      $pdf->Cell(140);
     $pdf->Cell(30,7,'Kepala Bimbel Star One Education Center,',0,1,'C');
     $pdf->Ln(12);
     $pdf->SetFont('Arial','B',9);
      $pdf->Cell(140);
     $pdf->Cell(30,7,'Agus Salim',0,1,'C');
     $pdf->Cell(135);
     $pdf->Cell(38,0.5,'','B',1,'L');
$pdf->Output();
?>







