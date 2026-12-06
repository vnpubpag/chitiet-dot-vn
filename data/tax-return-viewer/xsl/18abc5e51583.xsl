<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader_koMauSo">	

	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>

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
		<xsl:call-template name="tbaoHeader_koMauSo">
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
			Ngày <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayThayDoi,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayThayDoi,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ndungTBao/ngayThayDoi,'yyyy')"/>,  Cơ quan Thuế đã thay đổi thông tin tài khoản của người nộp thuế như sau:<br/>
			 Điện thoại:<b> <xsl:value-of select="$ndungTBao/dienThoai"/></b><br/>
	         Địa chỉ thư điện tử:<b> <xsl:value-of select="$ndungTBao/email"/></b><br/>			
			 Số chứng thư số: <b> <xsl:value-of select="$ndungTBao/serial"/></b><br/>
			 Tên nhà cung cấp:  <b><xsl:value-of select="$ndungTBao/issuer"/></b><br/>
			 Danh sách tờ khai đăng ký nộp qua mạng:<br/><br/>
		<table border="1" cellpadding="2" cellspacing="2" style="border-collapse:collapse">
			
				<tr>
					<td align="center"><b>STT</b></td>
					<td align="center"><b>Tờ khai</b></td>
					<td align="center"><b>Loại kỳ kê khai</b></td>
					<td align="center"><b>Kỳ bắt đầu</b></td>
					<td align="center"><b>Kỳ kết thúc</b></td>
			
				</tr>
				 <xsl:for-each select="$ndungTBao/DSachTKhaiDKy/SacThue">
					 <tr><td colspan="5"><b><xsl:value-of select="tenSacThue"/> </b></td></tr>
				      <xsl:for-each select="DangKyToKhai/ToKhai">
				           <tr>
							  <td align="center"><xsl:number level="any"/></td>
							  <td><xsl:value-of select="tenToKhai"/></td>
							  <td><xsl:value-of select="loaiKyKeKhai"/></td>
							  <td><xsl:value-of select="kyBatDau"/></td>
							  <td><xsl:value-of select="kyKetThuc"/></td>
							  </tr>
				        </xsl:for-each>	
				  </xsl:for-each>	
				
		</table><br/>
			<p>Để sử dụng dịch vụ đơn vị truy cập theo đường dẫn: http://kekhaithue.gdt.gov.vn</p>
			<i>Ghi chú: Thông báo được gửi tự động từ hệ thống khai thuế điện tử của Tổng cục Thuế.</i>
		</div>
				<div>
			<br/>
		</div>
		<table>
			<tr>
				<td style="border-top-style: solid; border-top-width: 1px; border-top-color: gray">
					<font color="gray">"Nộp hồ sơ khai thuế qua mạng là sự lựa chọn thông minh của bạn!"</font>
				</td>
			</tr>
		</table>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>