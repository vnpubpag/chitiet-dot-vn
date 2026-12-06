<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="hsoHeaderTVan">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="tenTBao"/>
	<xsl:param name="tenCQT"/>
	<xsl:param name="tIN"/>
	<xsl:param name="tenNNT"/>
	
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td>
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
					----------oOo----------<br/>
					<!--<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>-->
					</div>
				</td>
			</tr>
			<tr>
				<td style="vertical-align: top;" align="left">
					<div/>
					<div class="bieu_mau_div" style="width: auto; float: left;">
						<div>Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/>
							</b>
						</div>
					</div>	
				</td>
			</tr>
			<tr>
				<td align="center" style="text-transform: uppercase;">
					<br/>
					<b>HỒ SƠ</b><br/>
					<b><xsl:value-of select="$tenTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
	<br/>
	<table>
		<tr>
			<td><b><u><i>Kính gửi:</i></u></b></td>
			<td><xsl:value-of select="$tenCQT"/></td>
		</tr>
		<tr>
			<td>Tên người nộp thuế:</td>
			<td><xsl:value-of select="$tenNNT"/></td>
		</tr>
		<tr>
			<td>Mã số thuế:</td>
			<td><xsl:value-of select="$tIN"/></td>
		</tr>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="cQT" select="DKyThueDTu/DKyThue/TTinChung/CQT"/>
		<xsl:variable name="tTinDKyThue" select="DKyThueDTu/DKyThue/TTinChung/TTinDKyThue"/>
		<xsl:variable name="nDungDKy" select="/DKyThueDTu/DKyThue/NDungDKy"/>
		<xsl:call-template name="hsoHeaderTVan">
			<xsl:with-param name="mauTBao" select="'05-ĐK/T-VAN'"/>
			<xsl:with-param name="tenTBao" select="$tTinDKyThue/tenDKy"/>
			<xsl:with-param name="tenCQT" select="$cQT/tenCQT"/>
			<xsl:with-param name="tIN" select="$tTinDKyThue/tIN"/>
			<xsl:with-param name="tenNNT" select="$tTinDKyThue/tenNNT"/>
		</xsl:call-template>
		<div>
			<p>Cơ sở chúng tôi xin đăng ký các loại hồ sơ khai thuế nộp qua tổ chức cung cấp dịch vụ giá trị gia tăng về giao dịch điện tử trong lĩnh vực thuế (T-VAN).</p>
			<b>1. Tổ chức cung cấp dịch vụ T-VAN: <xsl:value-of select="$nDungDKy/ten_T_VAN"/></b><br/>
			<b>2. Danh sách hồ sơ khai thuế đăng ký nộp qua dịch vụ T-VAN:</b><br/>
			<table width="100%" cellpadding="3" cellspacing="2" style="border-collapse: collapse; text-align: center;">
					<tr bgcolor="#f0f0f0" style="font-weight: bold;">
						<th style="border: 1px solid #000;">Mã hồ sơ</th>
						<th style="border: 1px solid #000;">Tên hồ sơ</th>
						<th style="border: 1px solid #000;">Kỳ tính thuế bắt đầu nộp</th>
					</tr>
					<xsl:for-each select="$nDungDKy/DSachHSoDKyNop/NoiDungChiTiet">
					<tr>
						<td style="border: 1px solid #000;"><xsl:value-of select="maHSo"/></td>
						<td style="border: 1px solid #000; text-align: left;"><xsl:value-of select="tenHSo"/></td>
						<td style="border: 1px solid #000;"><xsl:value-of select="kyBDau"/></td>
					</tr>		
					</xsl:for-each>		
				</table>
				<p>Chúng tôi xin cam kết tính thuế, khai thuế và nộp thuế theo đúng các quy định pháp luật về thuế ./.</p>
			<hr/>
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