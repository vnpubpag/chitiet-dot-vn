<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC132_THNV">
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
				<b>Mẫu số F02 – DNSN</b>

<br/><i>(Ban hành kèm theo Thông tư số 132/2018/TT-BTC Ngày 28/12/2018 của Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>
		<b>
						BÁO CÁO TÌNH HÌNH THỰC HIỆN NGHĨA VỤ VỚI NGÂN SÁCH NHÀ NƯỚC
						 </b>
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
				
				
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 132/2018/TT-BTC Ngày 28/12/2018 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
				<xsl:call-template name="tkhaiHeader-plucBCTC132_THNV">
		<xsl:with-param name="mauTKhai" select="'F02 – DNSN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO TÌNH HÌNH THỰC HIỆN NGHĨA VỤ VỚI NGÂN SÁCH NHÀ NƯỚC'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_THNV">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_THNV"/>	
  
	<div class="ndungtkhai_div">
	<div class="content">

<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>Chỉ tiêu </b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Số còn phải nộp đầu năm </b></td>
            <td class="align-c"><b>Số phải nộp phát sinh trong  năm</b></td>
			<td class="align-c"><b>Số đã nộp trong năm</b></td>
			<td class="align-c"><b>Số còn phải nộp cuối năm</b></td>
        </tr>
        <tr>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2</b></td>
            <td class="align-c"><b>3</b></td>
            <td class="align-c"><b>4</b></td>
			<td class="align-c"><b>5</b></td>
			<td class="align-c"><b>6</b></td>
        </tr>
       
        <tr>
            <td>1. Thuế GTGT</td>
            <td class="align-c">01</td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopDauNam/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopPhatSinh/ct01"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc01/DaNopTrongNam/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopCuoiNam/ct01"/></td>
        </tr>
        <tr>
            <td>2. Thuế TNDN</td>
            <td class="align-c">02</td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopDauNam/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopPhatSinh/ct02"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc01/DaNopTrongNam/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopCuoiNam/ct02"/></td>
        </tr>
        <tr>
            <td>3. Các loại thuế, phí, lệ phí và các khoản phải nộp khác vào NSNN</td>
            <td class="align-c">03</td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopDauNam/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopPhatSinh/ct03"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc01/DaNopTrongNam/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopCuoiNam/ct03"/></td>
        </tr>
		 <tr>
            <td><b>TỔNG CỘNG</b></td>
            <td class="align-c"><b>10</b></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopDauNam/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopPhatSinh/ct04"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc01/DaNopTrongNam/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/PhaiNopCuoiNam/ct04"/></td>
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