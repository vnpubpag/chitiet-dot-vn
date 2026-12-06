<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="hsoHeaderTVan_Ngay">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="tenTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="noiTBao"/>
	
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td style="vertical-align: top;" align="right">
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
				<td>
					<div align="center" style="margin:0; padding:0;">
					CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập-Tự do-Hạnh phúc<br/>
					----------oOo----------<br/>
					<xsl:value-of select="$noiTBao"/>, ngày <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ngayTBao,'yyyy')"/>
					</div>
				</td>
			</tr>
			<tr>
				<td align="center" style="text-transform: uppercase;">
					<br/>
					<b><xsl:value-of select="$tenTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="cQT" select="DKyThueDTu/DKyThue/TTinChung/CQT"/>
		<xsl:variable name="tTinDKyThue" select="DKyThueDTu/DKyThue/TTinChung/TTinDKyThue"/>
		<xsl:variable name="nDungDKy" select="DKyThueDTu/DKyThue/NDungDKy"/>
		<xsl:call-template name="hsoHeaderTVan_Ngay">
			<xsl:with-param name="mauTBao" select="'03/ĐK-T-VAN-ĐLT'"/>
			<xsl:with-param name="tenTBao" select="$tTinDKyThue/tenDKy"/>
			<xsl:with-param name="ngayTBao" select="$tTinDKyThue/ngayDKy"/>
			<xsl:with-param name="noiTBao" select="$nDungDKy/diaDiemTB"/>
		</xsl:call-template>
		<br/>
		<div>
			<table>
				<tbody>
					<tr>
						<td>Kính gửi:</td>
						<td><xsl:value-of select="$cQT/tenCQT"/></td>
					</tr>
					<tr>
						<td>Tên người nộp thuế:</td>
						<td><xsl:value-of select="$tTinDKyThue/tenNNT"/></td>
					</tr>
					<tr>
						<td>Mã số thuế:</td>
						<td><xsl:value-of select="$tTinDKyThue/tIN"/></td>
					</tr>
				</tbody>
			</table>
			Chúng tôi đăng ký với cơ quan thuế được ngừng sử dụng dịch vụ T-VAN để thực hiện thủ tục:
			<br/>
			+ Đăng ký thuế điện tử 
			<!--<xsl:value-of select="$nDungDKy/dkyTDT"/> -->
			<xsl:if test="$nDungDKy/dkyTDT='true'">  <!-- checked -->
			   <input name="box1" type="checkbox" align="center" checked="Y" value="Y"/>
		   </xsl:if>
		   <xsl:if test="not($nDungDKy/dkyTDT='true')">  <!-- not checked -->
			   <input name="box1" type="checkbox" align="center" value="Y"/>
		   </xsl:if>
		   <br/>
			+ Kê khai thuế điện tử 
			<!--<xsl:value-of select="$nDungDKy/kkTDT"/> -->
			<xsl:if test="$nDungDKy/kkTDT='true'">  <!-- checked -->
			   <input name="box1" type="checkbox" align="center" checked="Y" value="Y"/>
		   </xsl:if>
		   <xsl:if test="not($nDungDKy/kkTDT='true')">  <!-- not checked -->
			   <input name="box1" type="checkbox" align="center" value="Y"/>
		   </xsl:if>
			<br/>
			Cụ thể như sau:<br/>
			- Thời điểm ngừng: từ ngày <xsl:value-of select="$nDungDKy/ngayNgung"/><br/>
			- Lý do ngừng : <xsl:value-of select="$nDungDKy/lyDoNgung"/><br/>
			Chúng tôi cam kết chịu trách nhiệm hoàn toàn trước pháp luật về tính chính xác, trung thực của nội dung nêu trên./.<br/>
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