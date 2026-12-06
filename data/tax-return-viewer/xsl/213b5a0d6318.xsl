<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="tbaoHeader1">	
	<xsl:param name="mauTBao"/>
	<xsl:param name="soTBao"/>
	<xsl:param name="ngayTBao"/>
	<xsl:param name="motaTBao"/>
	<xsl:variable name="NNhanTBaoThue" select="THONGBAO/NDUNG_TBAO/THONGBAO_CTIET/ROW_CTIET"/>
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td style="vertical-align: top;" align="right" colspan="2">
					<div/>
					
						<div align="center" style="border: 1px solid; float: right; min-height: 19px; padding: 10px; position: relative; top: -14px; width: 285px;">
					<span style="font-size: 12px; font-family: Times New Roman; line-height: 1.5; padding-top: 6pt; height: 11pt; direction: ltr; padding-bottom: 0pt">
					Mẫu số: <b><xsl:value-of select="$mauTBao"/></b><br/>
                    (<span style="font-size: 12px; font-family: Times New Roman; font-style: italic; ">Ban hành kèm theo Thông tư số 110/2015/TT-BTC
                    ngày 28/07/2015 của Bộ Tài chính</span>)
						<!-- <xsl:if test="MAU_TBAO !=''">
							<span>
								<xsl:value-of select="MAU_TBAO" />
							</span>
						</xsl:if> -->
					</span>
				</div>
					<!--<div class="bieu_mau_div" style="width: auto; float: right;">
						<div >Mẫu số: <b>
								<xsl:value-of select="$mauTBao"/><br/>
    (<span style="font-size: 12px; font-family: Times New Roman; font-style: italic; ">Ban hành kèm theo Thông tư số 110/2015/TT-BTC
                    ngày 28/07/2015 của Bộ Tài chính</span>)
							</b>
						</div>
					</div>	-->
				</td>
			</tr>
			<tr>
				<td width="30%">
					<div align="center" style="margin:0; padding:0;">
						BỘ TÀI CHÍNH <br/>
						TỔNG CỤC THUẾ<br/>
						 ----------------------<br/>
						 Số: <xsl:value-of select="$soTBao"/>/TB-TĐT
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
		<xsl:variable name="tbThue" select="THONGBAO/NDUNG_TBAO/THONGBAO_HDR"/>
		<xsl:variable name="NNhanTBaoThue" select="THONGBAO/NDUNG_TBAO/THONGBAO_CTIET/ROW_CTIET"/>
		<xsl:variable name="ndungTBao" select="TBaoThueDTu/TBaoThue/NDungTBao"/>
			
			<xsl:variable name="matthai" select="$NNhanTBaoThue/MA_TTHAI"/>
			
		<xsl:call-template name="tbaoHeader1">
			<xsl:with-param name="mauTBao" select="$tbThue/MAU_THONGBAO"/>
			<xsl:with-param name="soTBao" select="$tbThue/SO_THONGBAO"/>
			<xsl:with-param name="ngayTBao" select="$tbThue/NGAY_THONGBAO"/>
			<xsl:with-param name="motaTBao" select="'Xác nhận nộp hồ sơ thuế điện tử/ chứng từ nộp thuếđiện tử'"/>
		</xsl:call-template>
		<br/>
		<div>
			<table>
				<tbody>
					<tr>
					<td>     <b><i><u>Kính gửi: </u></i></b></td>
					<td>
							
					<xsl:choose>
		
					<xsl:when test="$tbThue/MST_NTHAY !=''">
						<xsl:value-of select="$tbThue/TEN_NTHAY"/>
					</xsl:when>
					
					<xsl:otherwise>
			
					<xsl:value-of select="$tbThue/TEN_NNOP"/>
					</xsl:otherwise>
					</xsl:choose>
					</td>
					</tr>
						<tr><td/><td/></tr>
					<tr>
					<br/>
						<td style="margin-top:10px;"> <i><span>   	  Mã số thuế của NNT:  </span></i></td>
						<td style="margin-top:10px;">
				
								 
					<xsl:choose>
					<xsl:when test="$tbThue/MST_NTHAY !=''">
						<xsl:value-of select="$tbThue/MST_NTHAY"/>
					</xsl:when>
					<xsl:otherwise>
					<xsl:value-of select="$tbThue/MST_NNOP"/>
					</xsl:otherwise>
					</xsl:choose>
					</td>
					</tr>
				</tbody>
			</table>
			<br/>
			
			  
			   <xsl:choose>
        <xsl:when test="$matthai='17' ">
		     Căn cứ chứng từ nộp thuế điện tử của người nộp thuế gửi tới cơ quan thuế
			lúc <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'mi')"/> phút <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'ii')"/> giây,
			ngày <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tbThue/NGAY_HOSO,'yyyy')"/>, Cơ quan thuế xác nhận việc nộp chứng từ nộp thuếđiện tử của người nộp thuế, cụ thể như sau: <br/>
			<br/>
			     Tên chứng từ nộp thuế điện tử: Thông tin giấy nộp tiền
			<br/>
				<br/>
				
			<table cellpadding="0" cellspacing="0" border="1">
			<tbody>
			<tr align="center">
			<td style="height:23px; text-align: center;"><strong class="tb_strong">STT</strong></td>
			<td style="height:23px; text-align: center;"><strong class="tb_strong">Số GNT</strong></td>
			<td style="height:23px; text-align: center;"><strong class="tb_strong">MST thụ hưởng</strong></td>
			<td style="height:23px; text-align: center;"><strong class="tb_strong">Tên người thụ hưởng</strong></td>
			<td style="height:23px;  text-align: center;"><strong class="tb_strong">Tài khoản trích nợ</strong></td>
			<td style="height:23px;  text-align: center;"><strong class="tb_strong">Nộp cho KBNN</strong></td>

			<td style="height:23px;  ext-align: center;"><strong class="tb_strong">Tổng số tiền nộp NSNN</strong></td>

			</tr>
			<tr>
			<td style="text-align: center;">1</td>
			<td style="text-align: center;"><xsl:value-of select="$NNhanTBaoThue/SO_GNT"/></td>

			<td style="text-align: center;">
			<xsl:choose>
                <xsl:when test="$tbThue/MST_NTHAY !=''">
                  <xsl:if test="$tbThue/MST_NNOP !=''">
                      <xsl:value-of select="$tbThue/MST_NNOP"/>
                    </xsl:if>
                 </xsl:when>
                  <xsl:otherwise>
                     
                    </xsl:otherwise>
                </xsl:choose>
			</td>
			<td style="text-align: center;">
			<xsl:choose>
                    <xsl:when test="$tbThue/MST_NTHAY !=''">
                       <xsl:if test="$tbThue/TEN_NNOP !=''">
                        <xsl:value-of select="$tbThue/TEN_NNOP"/>
                      </xsl:if>
                     </xsl:when>
                  <xsl:otherwise>
                     
                    </xsl:otherwise>
                </xsl:choose>
			</td>
			<td style="text-align: center;"><xsl:value-of select="$NNhanTBaoThue/STK_NGHANG_NOP"/></td>
			<td style="text-align: center;"><xsl:value-of select="$NNhanTBaoThue/STK_KHOBAC_NOP"/> - <xsl:value-of select="$NNhanTBaoThue/TEN_KHOBAC_NOP"/></td>

			<td style="text-align: center;"><xsl:value-of select="ihtkk:formatNumber($NNhanTBaoThue/TONGTIENNOP)"/></td>

			</tr>
			</tbody>
			</table>
	
       <br/>
              <span>     Mã giao dịch điện tử:  </span>
			 <xsl:if test="$tbThue/MA_GDICH !=''">
                    <span>
                      <xsl:value-of select="$tbThue/MA_GDICH"/>
                    </span>
                  </xsl:if>

            <!-- code for dates later than 2014-10-01  -->
        </xsl:when>
        <xsl:otherwise>
			
			     Tên chứng từ nộp thuế điện tử: Thông tin giấy nộp tiền
			<br/>		<br/>
			<span>     Mã giao dịch điện tử:  </span>
			 <xsl:if test="$tbThue/MA_GDICH !=''">
                    <span>
                      <xsl:value-of select="$tbThue/MA_GDICH"/>
                    </span>
                  </xsl:if>
				  	<br/>		<br/>
			<span>     Số giấy nộp tiền:  </span>
			 <xsl:if test="$NNhanTBaoThue/SO_GNT !=''">
                    <span>
                      <xsl:value-of select="$NNhanTBaoThue/SO_GNT"/>
                    </span>
                  </xsl:if>
				    	<br/>		<br/>
			<span>     Lý do:  </span>
			 <xsl:if test="$NNhanTBaoThue/TEN_TTHAI !=''">
                    <span>
                      <xsl:value-of select="$NNhanTBaoThue/TEN_TTHAI"/>
                    </span>
                  </xsl:if>
            <!-- code for dates earlier than or equal to 2014-10-01 -->
        </xsl:otherwise>
    </xsl:choose>
			
	  
			
		</div>
		
		<br/>
		Để tra cứu thông tin đã nộp nói trên, xin vui lòng truy cập theo đường dẫn: http://nopthue.gdt.gov.vn.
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