<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader_03TB_ĐK">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>

	<table cellpadding="0" cellspacing="0" width="100%">

			
			<tr>
				<td width="20%">
					<div align="center" style="margin:0; padding:0;">
					       BỘ TÀI CHÍNH <br/>
						TỔNG CỤC THUẾ <br/>
						 ----------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/> /TB-TĐT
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
				<td/>
			</tr>
			<tr>
				<td colspan="3" align="center">
					<br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$motaTBao"/></b>
				</td>
			</tr>

	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBaoThueDTu/TBaoThue/TTinChung/TTinTBaoThue"/>
			<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="NNhanTBaoThue" select="TBaoThueDTu/TBaoThue/TTinChung/NNhanTBaoThue"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
		<xsl:call-template name="tbaoHeader_03TB_ĐK">
			<xsl:with-param name="soTBao" select="$tbThue/soTBao"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/ngayTBao"/>
			<xsl:with-param name="motaTBao" select="$tbThue/tenTBao"/> 
		</xsl:call-template>	
		<div>           Cục Thuế/Chi cục Thuế thông báo mã số thuế của cá nhân như sau:</div>
		<div>           The Tax Department of Province/City/district hereby would like to inform your TIN as follows:</div>
		<div>           <b>Mã số thuế: </b><xsl:value-of select="$NNhanTBaoThue/maNNhan"/></div>
		<div>           Tax identification number</div>
		<div>           <b>Tên người nộp thuế: </b><xsl:value-of select="$NNhanTBaoThue/tenNNhan"/></div>
		<div>           Full name of Taxpayer</div>
		<div>           <b>Số CMND hoặc CCCD hoặc Hộ chiếu </b><xsl:value-of select="$ndungTBao/soID"/> <b> ngày cấp </b> <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayCap,'dd/mm/yyyy')"/> <b> nơi cấp </b><xsl:value-of select="$ndungTBao/noiCap"/></div>
		<div>           Number of identify card/citizen identification/passport <xsl:value-of select="$ndungTBao/soID"/> date of isue <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayCap,'dd/mm/yyyy')"/> place of isue <xsl:value-of select="$ndungTBao/noiCap"/></div>
		<div>           <b>Địa chỉ thường trú: </b><xsl:value-of select="$ndungTBao/diaChiThuongTru"/></div>
		<div>           Residential address</div>
		<div>           <b>Địa chỉ cư trú: </b> <xsl:value-of select="$ndungTBao/diaChiCuTru"/></div>
		<div>           Current add</div>
		<div>           <b>Ngày cấp mã số thuế: </b><xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayCapMST,'dd/mm/yyyy')"/></div>
		<div>           Date of issue</div>
		<div>           Yêu cầu người nộp thuế phải sử dụng mã số thuế theo đúng quy định kể từ ngày được cơ quan thuế cấp mã số thuế.</div>
		<div>           You are required to use this Tax Identification Number in accordance with stipulated regulations as from the date of TIN issuance.</div>

		
					<table>
							<tr>
						        <td width="50%"/>
						        <td width="10%"/>			
							    <td width="40%" class="align-c"><b>THỦ TRƯỞNG CƠ QUAN THUẾ</b></td>
							</tr>

							<tr>
								 <td width="50%"/>
						        <td width="10%"/>	
								<td width="40%" class="align-c">DIRECTOR OF TAX DEPARTMENT</td>
							</tr>
					</table>
			<br/>	
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>