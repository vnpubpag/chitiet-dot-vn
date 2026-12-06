<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC71_BDVCSH">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:50%;text-align:center">
				<b>Mẫu số F02 - HTX</b>

<br/><i>(Kèm theo Thông tư số 71/2024/TT-BTC ngày 07 tháng 10 năm 2024 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						BÁO CÁO TÌNH HÌNH TĂNG, GIẢM VỐN CHỦ SỞ HỮU CỦA HTX
						 </b>
						
						 
						
					</td>
				</tr>
				<!-- <tr>
					<td class="align-c" colspan="2">
					
					Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr> -->
				
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC71">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 125/2011/TT-BTC ngày 05/09/2011 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL2" select="''"/>
			<xsl:call-template name="tkhaiHeader-plucBCTC71_BDVCSH">
		<xsl:with-param name="mauTKhai" select="'B05 - CTQ'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO TÌNH HÌNH BIẾN ĐỘNG VỐN CHỦ SỞ HỮU'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	 </xsl:call-template>

<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_THVCSH">	
	<xsl:variable name="pluc04" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_THVCSH"/>	
	

	 
	<div class="ndungtkhai_div">
	<div class="content">
	
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <!-- <td class="align-c" rowspan="3"><b>Thuyết minh </b></td> -->
            <td class="align-c" rowspan="2"><b>Số dư đầu năm</b></td>
            <td class="align-c" colspan="2"><b>Số tăng/giảm trong năm</b></td>
            <td class="align-c" rowspan="2"><b>Số dư cuối năm</b></td>
        </tr>
		
		<!-- <tr>
			<td class="align-c" rowspan="2"><b>Số tăng</b></td>
			<td class="align-c" rowspan="2"><b>số giảm</b></td>
			
		 </tr> -->
        <!-- <tr> -->
            <!-- <td class="align-c" rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" colspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c" colspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
            <!-- <td class="align-c"  rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThueTruMot($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
             <!-- <td class="align-c"  rowspan="2"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></td> -->
        <!-- </tr>   -->
        <tr>
			

			<td class="align-c"><b>Số tăng</b></td>
			<td class="align-c"><b>Số giảm</b></td>
			<!-- <td class="align-c"><b>Tăng</b></td>
			<td class="align-c"><b>Giảm</b></td> -->

		  </tr>      
        
        <tr>
            <td class="align-c"><b>A</b></td>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2</b></td>
            <td class="align-c"><b>3</b></td>
            <td class="align-c"><b>4</b></td>
        </tr>
		<tr>
            <td>I. Vốn đầu tư của chủ sở hữu</td>
          <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct01"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct01"/></td> 
       </tr>
	   <tr>
            <td>1. Vốn góp của thành viên (thành viên chính thức, thành viên liên kết, góp vốn)</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct02"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct02"/></td> 
       </tr>
	   <tr>
            <td>2. Nguồn vốn khác</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct03"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct03"/></td> 
       </tr>
	    <tr>
            <td>II. Quỹ chung không chia của HTX</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct04"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct04"/></td> 
       </tr>
	   <tr>
            <td>1. Quỹ chung không chia</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct05"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct05"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct05"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct05"/></td> 
       </tr>
	    <tr>
            <td>2. Nguồn hình thành quỹ chung không chia</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct06"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct06"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct06"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct06"/></td> 
       </tr>
	    <tr>
            <td>III. Các quỹ thuộc vốn chủ sở hữu</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct07"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct07"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct07"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct07"/></td> 
       </tr>
	    <tr>
            <td>IV. Lợi nhuận sau thuế chưa phân phối</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauNam/ct08"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoTang/ct08"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoGiam/ct08"/></td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiNam/ct08"/></td> 
       </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
    
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC71">   
</xsl:call-template>


<div id="sigDiv"/>
</td>
</tr>


</table>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>