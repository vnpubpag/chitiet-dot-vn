<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td style="vertical-align: top;" align="right" colspan="2">
					<div/>
					<div class="bieu_mau_div" style="width: auto; float: right;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
						</div>
					</div>	
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						TỔNG CỤC THUẾ <br/>
						 ----------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/>
					</div>
				</td>
				<td width="70%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
					----------oOo----------<br/>
					<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
				<td colspan="2" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$motaTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:call-template name="tbaoHeader">
			<xsl:with-param name="mauTBao" select="''"/>
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/>
		</xsl:call-template>
		
		<div>
			<table>
				<tbody>
					<tr>
						<td><b><i><u>Kính gửi:</u></i></b></td>
						<td><xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></td>
					</tr>
					<tr>
						<td/>
						<td>Mã số thuế:<xsl:value-of select="$NNhanTBaoThue/maNNhan"/></td>
					</tr>
				</tbody>
			</table>
			<br/>
			<xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'ii')"/> giây, ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayXacNhan,'yyyy')"/>, Cơ quan Thuế đã nhận được hồ sơ khai thuế của đơn vị, gồm có:<br/>
			<table>
				<tbody>
					<tr bgcolor="#f0f0f0" style="font-weight: bold;">
						<th align="center">STT</th>
						<th align="center">Tờ khai/Phụ lục</th>
						<th align="center">Loại tờ khai</th>
						<th align="center">Kỳ tính thuế</th>
						<th align="center">Lần nộp</th>
						<th align="center">Nơi nộp</th>
					</tr>
					<xsl:for-each select="$ndungTBao/DSachHSoNop/NDungDSach">
					<tr>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/id"/></td>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/tenTKhai-phuluc"/></td>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/loaiTKhai"/></td>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/kyTinhThue"/></td>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/lanNop"/></td>
						<td><xsl:value-of select="$ndungTBao/DSachHSoNop/NDungDSach/noiNop"/></td>
					</tr>
					</xsl:for-each>
				</tbody>
			</table>
			Để tra cứu thông tin đã kê khai, xin vui lòng truy cập theo đường dẫn: http://kekhaithue.gdt.gov.vn<br/><br/>
			<i>Ghi chú: Thông báo được gửi tự động từ hệ thống khai thuế điện tử của Tổng cục Thuế.</i><br/><br/>
			<hr/><br/>
			<font color="gray">"Nộp hồ sơ khai thuế qua mạng là sự lựa chọn thông minh của bạn!"</font>
		</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>