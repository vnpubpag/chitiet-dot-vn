<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_03_KTCN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/SoThongBaoNopNSNN">									
                            Số: <xsl:value-of select="$tkchinh/SoThongBaoNopNSNN"/>
						</xsl:if>
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>
	</xsl:template>
 <xsl:template name="tkhaiFooter_03_KTCN">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td style="width:50%;text-align:center"/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:50%;text-align:center">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
						<br/>
						<i>Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:50%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:50%;text-align:center"/>
					<td style="width:50%;text-align:center">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
			<xsl:call-template name="tkhaiHeader_03_KTCN">
				<xsl:with-param name="mauTKhai" select="'03/KTCN'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>
	    
		<div style="width:90%;padding-top: 6pt;text-align:center">
		<b>THÔNG BÁO<br/>Về việc nộp tiền thuế nợ vào NSNN</b>
		<br/>────────────<br/></div>
		<br/>
		
		<div style="padding-top: 6pt">          Căn cứ Luật Quản lý thuế;</div>
		
		<div style="padding-top: 6pt">          Căn cứ Điều 22 Thông tư số 80/2021/TT-BTC ngày 29 tháng 09 năm 2021 của Bộ trưởng Bộ Tài chính;</div>
		
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/>, mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>, 
		địa chỉ nhận thông báo: <xsl:value-of select="$tkchinh/dia_ChiNhanTB"/> thông báo đến <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> như sau:</div>
		
		<div style="padding-top: 6pt;text-align:justify">          1. <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		đã được đơn vị sử dụng vốn NSNN là <xsl:value-of select="$tkchinh/ten_DonViSuDungVonNSNN"/> thanh toán vào ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_DonViThanhToan,'dd')"/> 
		tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_DonViThanhToan,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_DonViThanhToan,'yyyy')"/>, 
		số tiền thanh toán là <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_TienDonViThanhToan)"/> đồng.</div>
		
		<div style="padding-top: 6pt;text-align:justify">          2. <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		đã nộp tiền thuế vào NSNN ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_NopTienNSNN,'dd')"/> 
		tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_NopTienNSNN,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_NopTienNSNN,'yyyy')"/>, 
		số tiền là <xsl:value-of select="ihtkk:formatNumber($tkchinh/so_TienNopNSNN)"/> đồng.</div>
	
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		thông báo để <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> biết./.</div>

	
	<xsl:call-template name="tkhaiFooter_03_KTCN"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>