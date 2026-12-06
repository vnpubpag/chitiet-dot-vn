<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:param name="ma_nhang"/>
	<xsl:variable name="NNhanTBaoThue" select="THONGBAO/NDUNG_TBAO/THONGBAO_CTIET/ROW_CTIET"/>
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
						NGÂN HÀNG <xsl:value-of select="$ma_nhang"/> <br/>
						 ----------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/>/TB-NHTM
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
					<br/><br/><br/>
					<b>THÔNG BÁO</b><br/>
					<b><xsl:value-of select="$motaTBao"/></b>
				</td>
			</tr>
		</tbody>
	</table>
</xsl:template>
    

	<xsl:template match="/">
		<xsl:variable name="tbThue" select="TBAO_TKHOAN_NH"/>
		<xsl:call-template name="tbaoHeader">
			<xsl:with-param name="mauTBao" select="$tbThue/MAU_TBAO"/>
			<xsl:with-param name="soTBao" select="$tbThue/SO_TBAO"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NGAY_TBAO"/>
			<xsl:with-param name="motaTBao" select="'V/v Chấp nhận đăng ký sử dụng dịch vụ nộp thuế điện tử qua NHTM'"/>
			<xsl:with-param name="ma_nhang" select="$tbThue/MA_NHANG"/>
		</xsl:call-template>
		<div align="center" style="margin:0; padding:0;">
		_________________________________
		</div>
		<br/>
		<div>
			<table>
				<tbody>
					<tr>
						<td><b><i><u>Kính gửi:</u></i></b></td>
						<td><xsl:value-of select="$tbThue/TEN_NNT"/></td>
					</tr>
					<tr>
						<td/>
						<td>Mã số thuế: <xsl:value-of select="$tbThue/MST"/></td>
					</tr>
				</tbody>
			</table>
			<br/>
			Vào <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'ii')"/> giây,
			ngày <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'dd')"/>/<xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'mm')"/>/<xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_TBAO,'yyyy')"/>, NNT đã được Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> chấp nhận sử dụng dịch vụ nộp thuế điện tử.<br/>
			<br/>
			- Thông tin chi tiết như sau:
			<br/>
			<br/>
				      - Điện thoại: <xsl:value-of select="$tbThue/SDT_NNT"/><br/> 
				      - Địa chỉ thư điện tử: <xsl:value-of select="$tbThue/EMAIL_NNT"/><br/> 
				      - Số xê-ri chứng thư số: <xsl:value-of select="$tbThue/SERIAL_CERT_NTHUE"/><br/>
				      - Chủ thể chứng thư số: <xsl:value-of select="$tbThue/SUBJECT_CERT_NTHUE"/><br/>
				      - Tên tổ chức cung cấp chứng thư số: <xsl:value-of select="$tbThue/ISSUER_CERT_NTHUE"/><br/> 
				      - Thực hiện nộp thuế điện tử qua Ngân hàng : <xsl:value-of select="$tbThue/TEN_NHANG"/><br/>
				      - Số tài khoản sử dụng dịch vụ NTĐT: <br/>
				<xsl:for-each select="$tbThue/TTIN_TKHOAN/STK">
                            
                    <xsl:if test="$tbThue/TTIN_TKHOAN/STK !=''">
                      <span>-
                        <xsl:value-of select="."/>
                      </span>
                    </xsl:if>
					<br/>
              </xsl:for-each>
				<br/>
			Để sử dụng dịch vụ NNT truy cập theo đường dẫn: https://nopthue.gdt.gov.vn.<br/>
			<br/>
			Ngân  hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> thông báo để NNT biết, thực hiện./.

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