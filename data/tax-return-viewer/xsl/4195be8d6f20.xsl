<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeaderTVan">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="tenTBao"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>

			<tr>
				<td width="100%">
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
					----------oOo----------<br/>
					<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			<tr>
			<td style="vertical-align: top;" align="left">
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
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$tenTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="gDich" select="TBaoThueDTu/TBaoThue/NDungTBao/GDich"/>
		<xsl:variable name="cTietGDich" select="TBaoThueDTu/TBaoThue/NDungTBao/CTietGDich"/>
		<xsl:variable name="noiDung05GDTVAN" select="TBaoThueDTu/TBaoThue/NDungTBao/CTietGDich/NoiDung05GD/NoiDung05GDTVAN"/>
		<xsl:call-template name="tbaoHeaderTVan">
			<xsl:with-param name="mauTBao" select="'05-GD/T-VAN'"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="tenTBao" select="$tbThue/tenTBao"/>
		</xsl:call-template>
		<br/>
		<div>
			<table cellpadding="3" cellspacing="2" width="100%">
				<tr>
					<td>Mã giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/maGDich"/></td>
				</tr>
				<tr>
					<td>Mã loại giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/maLoaiGDich"/></td>
				</tr>
				<tr>
					<td>Nội dung giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/ndungGDich"/></td>
				</tr>		
				<tr>
					<td>Mã kết quả giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/maKQuaGDich"/></td>
				</tr>
				<tr>
					<td>Kết quả giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/kquaGDich"/></td>
				</tr>
				<tr>
					<td>Mã lỗi giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/maLoiGDich"/></td>
				</tr>
				<tr>
					<td>Mô tả lỗi giao dịch:</td>
					<td style="background-color: #DDE4FF;"><xsl:value-of select="$gDich/mtaLoiGDich"/></td>
				</tr>
				<tr>
					<td colspan="2">Chi tiết kết quả giao dịch:</td>
				</tr>
				<tr>
					<td colspan="2">
						<table width="100%" cellpadding="3" cellspacing="2" style="border-collapse: collapse; text-align: center;">
							<tr bgcolor="#f0f0f0" style="font-weight: bold;">
								<th style="border: 1px solid #000;">STT</th>
								<th style="border: 1px solid #000;">Mã hồ sơ</th>
								<th style="border: 1px solid #000;">Tên hồ sơ</th>
								<th style="border: 1px solid #000;">Kỳ kết thúc</th>
								<th style="border: 1px solid #000;">Mã kết quả</th>
								<th style="border: 1px solid #000;">Kết quả</th>
								<th style="border: 1px solid #000;">Mã lỗi</th>
								<th style="border: 1px solid #000;">Mô tả lỗi</th>
							</tr>
							<xsl:for-each select="$noiDung05GDTVAN">
							<tr>
								<td style="border: 1px solid #000;"><xsl:number level="any"/></td>
								<td style="border: 1px solid #000;"><xsl:value-of select="maHSo"/></td>
								<td style="border: 1px solid #000; text-align: left;"><xsl:value-of select="tenHSo"/></td>
								<td style="border: 1px solid #000;"><xsl:value-of select="kyNgung"/></td>
								<td style="border: 1px solid #000;"><xsl:value-of select="makquaCTietGDich"/></td>
								<td style="border: 1px solid #000;"><xsl:value-of select="mtaKquaCTietGDich"/></td>
								<td style="border: 1px solid #000;"><xsl:value-of select="maLoiCTietGDich"/></td>
								<td style="border: 1px solid #000; text-align: left;"><xsl:value-of select="mtaLoiCTietGDich"/></td>
							</tr>		
							</xsl:for-each>		
						</table>
					</td>
				</tr>
			</table>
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