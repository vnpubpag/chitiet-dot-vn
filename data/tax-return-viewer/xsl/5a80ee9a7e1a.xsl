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
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader1">	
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
							<div align="center" style="border: 1px solid; float: right; min-height: 19px; padding: 10px; position: relative; top: -14px; width: 285px;">
					<span style="font-size: 12px; font-family: Times New Roman; line-height: 1.5; padding-top: 6pt; height: 11pt; direction: ltr; padding-bottom: 0pt">
			Mẫu số: <b>04/TB-TĐT</b><br/>
                    (<span style="font-size: 12px; font-family: Times New Roman; font-style: italic; ">Ban hành kèm theo Thông tư số 110/2015/TT-BTC
                    ngày 28/07/2015 của Bộ Tài chính</span>)
						<!-- <xsl:if test="MAU_TBAO !=''">
							<span>
								<xsl:value-of select="MAU_TBAO" />
							</span>
						</xsl:if> -->
					</span>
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
	
	
	<xsl:variable name="NGAY_THONGBAO_NEW" select="TBAO_TKHOAN_NH/NGAY_TBAO"/>

	 
	  <xsl:variable name="date" select="10000 * substring($NGAY_THONGBAO_NEW, 7, 4) + 100 * substring($NGAY_THONGBAO_NEW, 4, 2) + substring($NGAY_THONGBAO_NEW, 1, 2)"/>

	    <xsl:choose>
        <xsl:when test="$date &gt; 20141001 ">
            <!-- code for dates later than 2014-10-01  -->
			<xsl:variable name="tbThue" select="TBAO_TKHOAN_NH"/>
		<xsl:call-template name="tbaoHeader1">
			<xsl:with-param name="mauTBao" select="$tbThue/MAU_TBAO"/>
			<xsl:with-param name="soTBao" select="$tbThue/SO_TBAO"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NGAY_TBAO"/>
			<xsl:with-param name="motaTBao" select="'V/v Không chấp nhận đăng ký sử dụng dịch vụ nộp thuế điện tử qua NHTM'"/>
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
						<td style="padding-left: 50px; font-size: 15px"><b><i><u>Kính gửi:</u></i></b></td>
						<td><xsl:value-of select="$tbThue/TEN_NNT"/></td>
					</tr>
					<tr style="margin-top: 5px;">
						<td style="padding-left: 50px; font-size: 15px"> <i>Mã số thuế:</i></td>
						<td> <xsl:value-of select="$tbThue/MST"/></td>
					</tr>
				</tbody>
			</table>
			<br/>
				  	  	  	  	  Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> không chấp thuận đăng ký thực hiện thủ tục nộp thuế điện tử thông qua tài khoản của Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/>
			<br/>
			<br/>
				  	  	  	  	  Lý do: <xsl:value-of select="$tbThue/LDO_TCHOI"/>
			<br/>
			<br/>
				  	  	  	  	  Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> thông báo để người nộp thuế biết, thực hiện./.

		</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
			
        </xsl:when>
        <xsl:otherwise>
            <!-- code for dates earlier than or equal to 2014-10-01 -->
			<xsl:variable name="tbThue" select="TBAO_TKHOAN_NH"/>
		<xsl:call-template name="tbaoHeader">
			<xsl:with-param name="mauTBao" select="$tbThue/MAU_TBAO"/>
			<xsl:with-param name="soTBao" select="$tbThue/SO_TBAO"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NGAY_TBAO"/>
			<xsl:with-param name="motaTBao" select="'V/v Không chấp nhận đăng ký sử dụng dịch vụ nộp thuế điện tử qua NHTM'"/>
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
			Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> không chấp thuận đăng ký sử dụng dịch vụ Nộp thuế điện tử thông qua tài khoản của Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/>
			<br/>
			<br/>
			Lý do: <xsl:value-of select="$tbThue/LDO_TCHOI"/>
			<br/>
			<br/>
			Ngân hàng: <xsl:value-of select="$tbThue/TEN_NHANG"/> thông báo để NNT biết, thực hiện./.

		</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
        </xsl:otherwise>
    </xsl:choose>
	
		
	</xsl:template>		
</xsl:stylesheet>