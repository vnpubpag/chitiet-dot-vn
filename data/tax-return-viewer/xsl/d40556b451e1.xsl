<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_01_MTCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						<b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/></b><br/>
						 __________<br/>
						 Số: <xsl:value-of select="$tkchinh/so"/><br/>
						V/v: Đề nghị miễn tiền chậm nộp
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc<br/>
					----------oOo----------<br/>
					<i><xsl:value-of select="$tkchinh/diaDanh"/> Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</div>
				</td>
				</tr>
				<tr>
				<td colspan="2" align="center">
					<br/>
					Kính gửi: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/><br/><br/>
				</td>
				</tr>
				<tr>
					<td colspan="3">
						Tên người nộp thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						Địa chỉ nhận thông báo: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/dchiNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="2">
						Điện thoại: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/dthoaiNNT"/>
						E-mail: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/emailNNT"/>
					</td>
				</tr>
			</table>
		</div>
				
	</xsl:template>
 <xsl:template name="tkhaiFooter_MTCN">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<!-- <xsl:variable name="kskthue" select='HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue' />
	<xsl:variable name="kskthue" select='HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue' /> -->
	<div class="footer_div">
			<table>
			<tr>
					<td width="30%">
					<div align="center" style="margin:0; padding:0;"/>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					<i><xsl:value-of select="$tkchinh/diaDanh"/> Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/></i><br/>
					<b>NGƯỜI NỘP THUẾ hoặc <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
					<br/>
					(Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có) hoặc <br/> ký điện tử)
					</div>
				</td>
				</tr>
		</table>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_MTCN">
		<xsl:with-param name="mauTKhai" select="'01/MTCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
                      <!-- <table class="tkhai_table"> -->
                        <tr>
					<td colspan="3">
						Ngành nghề kinh doanh chính: <xsl:value-of select="$tkchinh/nnkd"/><br/><br/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/> đề nghị <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/> miễn tiền chậm nộp phát sinh trong năm 2020 và năm 2021 còn nợ theo Nghị quyết số 406/NQ-UBTVQH15 do phát sinh lỗ trong kỳ tính thuế năm 2020 với số tiền là: <xsl:value-of select="$tkchinh/soTien"/> đồng (Viết bằng chữ: <xsl:value-of select="$tkchinh/soTienVietBangChu"/> đồng).<br/><br/>
					</td>
				</tr>
				<tr>
						<td colspan="3"><xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/> xin gửi kèm các tài liệu (nếu có):<br/></td>
					</tr>
						<xsl:for-each select="$tkchinh/TaiLieuDinhKem/Tailieu">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td>(<xsl:value-of select="$currentRows"/>)</td>
								<td><xsl:value-of select="tenTaiLieu"/></td><br/>
	         				</tr>	
	         		</xsl:for-each><br/>
					<td colspan="3">
						<xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/> xin chịu trách nhiệm trước pháp luật về tính chính xác của kết quả sản xuất kinh doanh nêu trên./.<br/>
					</td>
					<xsl:call-template name="tkhaiFooter_MTCN"/>
				
						<!-- </table>-->
							<table style="page-break-inside: avoid;"> 
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		</div>	
		</div>
		
					</xsl:template>	

</xsl:stylesheet>