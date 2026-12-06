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
		<div>            Cơ quan Thuế nhận được Giấy đề nghị hoàn trả khoản thu NSNN số <xsl:value-of select="$ndungTBao/soDNHT"/> ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayDNHT,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayDNHT,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayDNHT,'yyyy')"/> của <xsl:value-of select="$NNhanTBaoThue/tenNNhan"/> - <xsl:value-of select="$NNhanTBaoThue/maNNhan"/> và hồ sơ gửi kèm theo. </div>
		<div>           Căn cứ quy định tại <xsl:value-of select="$ndungTBao/quyDinh"/>, cơ quan Thuế thông báo tạm dừng giải quyết hồ sơ đề nghị hoàn thuế của người nộp thuế.</div>
		<div>           Lý do: <xsl:value-of select="$ndungTBao/lyDo"/></div>
		<div>           Sau khi có đủ căn cứ <xsl:value-of select="$ndungTBao/canCu"/>, cơ quan Thuế sẽ tiếp tục giải quyết hồ sơ hoàn thuế theo quy định.</div>
		<div>           Nếu có vướng mắc, xin liên hệ với cơ quan Thuế để được giải đáp.</div>
		<div>           Số điện thoại: <xsl:value-of select="$ndungTBao/soDienThoaiCQT"/></div>
		<div>           Địa chỉ: <xsl:value-of select="$ndungTBao/diaChiCQT"/></div>
		
		
					<table>
							<tr>
						        <td width="50%"/>
						        <td width="10%"/>			
							    <td width="40%" class="align-c">THỦ TRƯỞNG CƠ QUAN THUẾ</td>
							</tr>

							<tr>
								 <td width="50%"/>
						        <td width="10%"/>	
								<td width="40%" class="align-c"><i>(Ký, ghi rõ họ tên, chức vụ và đóng dấu)</i></td>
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