<?php
require('assets/phpfpdf/fpdf.php');
include'koneksi.php';
if(@$_POST['cetak']){
        $id=mysqli_real_escape_string($koneksi,$_POST['jk']);
        $maha=mysqli_query($koneksi,"SELECT * FROM tab_siswa as s JOIN tab_kelas as k ON s.id_kelas=k.id_kelas where s.jenis_kelamin='$id'");
        $a=mysqli_fetch_array($maha);
        $ko=$a['jenis_kelamin'];
      }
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
  }
  function Footer(){
    $this->SetY(-15);
    $this->SetFont('Arial','I',8);
    //page number
    $this->Cell(0,10,'Page'.$this->PageNo().'/{nb}',0,0,'C');
  }
}
//instance objek dan memberikan pengaturan halaman pdf
$pdf=new PDF('L','mm','A4');
$pdf->AliasNbPages();
$pdf->SetMargins(15,15,15);
$pdf->AddPage();
$pdf->SetFont('Arial','B','16');

$pdf->SetFont('Arial','B','12');
$pdf->Cell(270,7,'DAFTAR SISWA BIMBEL STAR ONE EDUCATION CENTER',0,1,'C');
$pdf->Cell(190,7,'Jenis Kelamin: '.$ko,0,1,'L');

//memberikan space kebawah agar tidak rapat
$pdf->Cell(10,7,'',0,1);

$pdf->SetFont('Arial','B',10);
$pdf->Cell(20,8,'NIS',1,0,'C');
$pdf->Cell(50,8,'Nama Siswa',1,0,'C');
$pdf->Cell(27,8,'Uang Les',1,0,'C');
$pdf->Cell(90,8,'Alamat',1,0,'C');
$pdf->Cell(35,8,'No Telpon',1,0,'C');
$pdf->Cell(27,8,'Kelas',1,1,'C');
//$pdf->Cell(27,8,'Kelas',1,1,'C');
//$pdf->Cell(22,20,'Foto',1,1);

$pdf->SetFont('Arial','','10');


 if(@$_POST['cetak']){
        $id=mysqli_real_escape_string($koneksi,$_POST['jk']);
        $maha=mysqli_query($koneksi,"SELECT * FROM tab_siswa as s JOIN tab_kelas as k ON s.id_kelas=k.id_kelas where s.jenis_kelamin='$id'");
        if(mysqli_num_rows($maha)>0){
        while($row=mysqli_fetch_array($maha)){

//$fo=$row['foto'];
//$foto='assets/img/siswa/'.$fo;
$pdf->Cell(20,8,$row['nis'],1,0);
$pdf->Cell(50,8,$row['nama_siswa'],1,0);
$pdf->Cell(27,8,$row['uang_les'],1,0);
$pdf->Cell(90,8,$row['alamat'],1,0);
$pdf->Cell(35,8,$row['no_telp_siswa'],1,0);
$pdf->Cell(27,8,$row['kode_kelas'],1,1);
//$pdf->Cell(10,20,$pdf->Image($foto, $pdf->GetX(),$pdf->GetY(),15,15),0,1,'C');
//$pdf->Cell(30,6,Image('assets/img/siswa/'.$foto,1,1);
}
}else{
  echo"<script>alert('Data tidak ditemukan')</script>";
  //echo"<script>location='laporan_siswa.php';</script>";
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