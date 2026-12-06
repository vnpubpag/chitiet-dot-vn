<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_05_TT179">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số <xsl:value-of select="$mauTKhai"/><br/>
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
						<xsl:if test="$tkchinh/SoDeNghiXoaNo">									
                            Số: <xsl:value-of select="$tkchinh/SoDeNghiXoaNo"/>
						</xsl:if>
						<br/>V/v đề nghị xóa nợ tiền thuế, tiền phạt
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
 <xsl:template name="tkhaiFooter_05_TT179">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					<td/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:30%;text-align:center">
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i><br/>
						<b>GIÁM ĐỐC</b>
						<br/>
						<i>(Ký, ghi rõ họ tên, đóng dấu)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:30%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td/>
					<td style="width:30%;text-align:center">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 179/2013/TT-BTC ngày 02/12/2013'"/>
		<xsl:call-template name="tkhaiHeader_05_TT179">
			<xsl:with-param name="mauTKhai" select="'05'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
	    
		<div style="width:90%;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>

		<div style="padding-top: 6pt;text-align:justify">          Căn cứ Thông tư số 179/2013/TT-BTC ngày 02 tháng 12 năm 2013 của Bộ Tài chính hướng dẫn xóa nợ tiền thuế, 
		tiền phạt không có khả năng thu hồi phát sinh trước ngày 01 tháng 7 năm 2007, <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		đề nghị <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> xóa nợ tiền thuế, tiền phạt không có khả năng thu hồi phát sinh trước ngày 01/7/2007 đến nay còn nợ. Cụ thể như sau:</div>
		
		<div style="padding-top: 6pt">          1. Đối tượng xóa nợ</div>
		<div style="padding-top: 4pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> thuộc đối tượng xóa nợ 
		theo quy định tại Khoản 3 và Khoản 4 Điều 2 Thông tư số 179/2013/TT-BTC (nêu trên).</div>
		
		<div style="padding-top: 6pt">          2. Điều kiện xóa nợ</div>
		<div style="padding-top: 4pt;text-align:justify">           <xsl:value-of select="$ttkthue/NNT/tenNNT"/> đủ điều kiện xóa nợ quy định tại 
		Khoản 3 và Khoản 4 Điều 3 Thông tư số 179/2013/TT-BTC gồm:</div>
		<div><xsl:for-each select="$tkchinh/DieuKienXoaNo/DieuKien">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 4pt;text-align:justify">          - <xsl:value-of select="tenDieuKien"/></div>													 
			</xsl:for-each>
		</div>
		<div style="padding-top: 4pt;text-align:justify">          Lý do: <xsl:value-of select="$tkchinh/ten_LyDoDeNghiXoaNo"/></div>
		
		<div style="padding-top: 6pt">          3. Số tiền thuế, tiền phạt đề nghị xóa nợ</div>
		<div style="padding-top: 4pt">          Tổng số tiền thuế, tiền phạt <xsl:value-of select="$ttkthue/NNT/tenNNT"/> 
		đề nghị xóa nợ là <xsl:value-of select="ihtkk:formatNumber($tkchinh/tong_TienDeNghiXoaNo)"/> đồng.</div>


		<div style="padding-top: 6pt">          4. Tài liệu gửi kèm:</div>
		<div><xsl:for-each select="$tkchinh/TaiLieuGuiKem/TaiLieu">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 4pt;text-align:justify">          (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="tenTaiLieu"/></div>													 
			</xsl:for-each>
		</div>
		
		
	<xsl:call-template name="tkhaiFooter_05_TT179"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>